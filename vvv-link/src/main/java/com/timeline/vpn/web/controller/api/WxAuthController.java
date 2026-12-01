package com.timeline.vpn.web.controller.api;

import com.timeline.vpn.Constant;
import com.timeline.vpn.dao.db.UserDao;
import com.timeline.vpn.dao.db.WxBindDao;
import com.timeline.vpn.dao.db.WxBindPo;
import com.timeline.vpn.model.form.UserRegForm;
import com.timeline.vpn.model.po.UserPo;
import com.timeline.vpn.model.vo.JsonResult;
import com.timeline.vpn.service.CacheService;
import com.timeline.vpn.service.UserService;
import com.timeline.vpn.wxapi.WxMiniClient;

import jakarta.servlet.http.HttpServletRequest;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.security.SecureRandom;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * 微信小程序登录/绑定（POST /api/game/v1/wxlogin、/wxbind，2026-12-01 三端开工）。
 *
 * <p>落点必须在 vvv-link（builder-check 结论）：只有 {@link UserService#reg} 与
 * {@link CacheService#putUser} 能产出合法 vpn.user 行与 token_* Redis 会话；链接表
 * game_wechat_bind 只记 openid→user_id 一行（V003），vpn.user 不碰。
 *
 * <p>皮与 GameLoginController 完全同款：无 .json 后缀（不过 UserCheck/HostFilter）、
 * JSON body、data 明文（覆写 getData，理由见 GameLoginController 类注释）、中文文案。
 * buildBaseQuery 复用同包静态方法（同族登录入口，构造口径单点维护）。
 *
 * <p>wxlogin 无绑定分支建"最小 user"：name=wx_+openid 前 8 位（撞 uk_name 后缀 1..9），
 * pwd 是 32 字节随机十六进制（reg 走 PBKDF2+RADIUS 全链路，这个 pwd 服务端不留存——
 * wx_ 账号只经 openid 再进，不需要人肉密码登录；真忘了就走客服，语义与 TS 蓝图一致）。
 * 发 token 走 cacheService.putUser（不发 userService.login：设备数校验对 wx_ 号无意义，
 * 且 login 的 areaMi/积分字段这条路径一律不出网）。
 */
@RestController
@RequestMapping("/api/game/v1")
public class WxAuthController {

    private static final Logger LOGGER = LoggerFactory.getLogger(WxAuthController.class);
    private static final SecureRandom RANDOM = new SecureRandom();
    /** 与 GameLoginController.DEFAULT_SEX 同口径（vpn.user.sex 无业务读取，"0"=未填）。 */
    private static final String DEFAULT_SEX = "0";

    private final WxMiniClient wx;
    private final WxBindDao binds;
    private final UserService userService;
    private final CacheService cache;
    private final UserDao userDao;

    public WxAuthController(WxMiniClient wx, WxBindDao binds, UserService userService,
                            CacheService cache, UserDao userDao) {
        this.wx = wx;
        this.binds = binds;
        this.userService = userService;
        this.cache = cache;
        this.userDao = userDao;
    }

    @PostMapping("/wxlogin")
    public JsonResult wxLogin(HttpServletRequest request,
                              @RequestBody(required = false) Map<String, String> body) {
        String code = body == null ? null : body.get("code");
        if (!StringUtils.hasText(code)) {
            return new JsonResult(Constant.ResultErrno.ERRNO_PARAM, "code 不能为空");
        }
        try {
            WxMiniClient.WxSession s = wx.code2session(code);
            if (!s.ok()) {
                LOGGER.warn("wxlogin code rejected: {}", s.errmsg());
                return new JsonResult(Constant.ResultErrno.ERRNO_PARAM, "微信登录失败，请重试");
            }
            UserPo user = resolveOrCreateUser(request, s);
            if (user == null) {
                return new JsonResult(Constant.ResultErrno.ERRNO_SYSTEM, "登录失败，请稍后再试");
            }
            String token = cache.putUser(user);
            Map<String, Object> data = new LinkedHashMap<>();
            data.put("token", token);
            data.put("name", user.getName());
            // 明文 data（同 GameLogin.login 的两条覆写理由）
            return new JsonResult(data) {
                @Override public Object getData() { return data; }
            };
        } catch (RuntimeException e) {
            LOGGER.error("wxlogin error", e);
            return new JsonResult(Constant.ResultErrno.ERRNO_SYSTEM, "登录失败，请稍后再试");
        }
    }

    /** 已绑定 → 直接按 user_id 取行；未绑定 → 建最小 user + 插链接行。撞名/取不到行返回 null。 */
    private UserPo resolveOrCreateUser(HttpServletRequest request, WxMiniClient.WxSession s) {
        WxBindPo bound = binds.findByOpenid(s.openid());
        if (bound != null) {
            UserPo po = userDao.getById(bound.userId());
            if (po == null) {
                LOGGER.warn("wxlogin bind points at missing user: openid={}, userId={}",
                    s.openid(), bound.userId());
            }
            return po;
        }
        String name = uniqueWxName(s.openid());
        if (name == null) {
            LOGGER.warn("wxlogin name space exhausted for openid={}", s.openid());
            return null;
        }
        // reg() 要求 pwd/rePwd 一致并走 PBKDF2 + RADIUS 加账号（checkService.addRadUser），
        // 随机密码不留存：openid 就是这类账号的钥匙。
        String randomPwd = randomHex32();
        UserRegForm form = new UserRegForm();
        form.setName(name);
        form.setPwd(randomPwd);
        form.setRePwd(randomPwd);
        form.setSex(DEFAULT_SEX);
        userService.reg(form, GameLoginController.buildBaseQuery(request));
        UserPo po = userDao.exist(name);
        if (po == null) {
            LOGGER.warn("wxlogin reg succeeded but user row missing: name={}", name);
            return null;
        }
        binds.insert(po.getId(), s.openid(), s.unionid(), System.currentTimeMillis());
        return po;
    }

    /** wx_ + openid 前 8 位；uk_name 冲突按后缀 1..9（再撞返回 null，交由调用方出系统错）。 */
    private String uniqueWxName(String openid) {
        String base = "wx_" + openid.substring(0, Math.min(8, openid.length()));
        if (userDao.exist(base) == null) return base;
        for (int i = 1; i <= 9; i++) {
            String candidate = base + i;
            if (userDao.exist(candidate) == null) return candidate;
        }
        return null;
    }

    @PostMapping("/wxbind")
    public JsonResult wxBind(HttpServletRequest request,
                             @RequestBody(required = false) Map<String, String> body) {
        String token = request.getHeader(Constant.HTTP_TOKEN_KEY);
        UserPo me = StringUtils.hasText(token) ? cache.getUser(token) : null;
        if (me == null) {
            return new JsonResult(Constant.ResultErrno.ERRNO_NEED_LOGIN, "请先登录");
        }
        String code = body == null ? null : body.get("code");
        if (!StringUtils.hasText(code)) {
            return new JsonResult(Constant.ResultErrno.ERRNO_PARAM, "code 不能为空");
        }
        try {
            WxMiniClient.WxSession s = wx.code2session(code);
            if (!s.ok()) {
                return new JsonResult(Constant.ResultErrno.ERRNO_PARAM, "微信授权失败，请重试");
            }
            WxBindPo bound = binds.findByOpenid(s.openid());
            if (bound != null) {
                if (bound.userId() == me.getId()) {
                    return new JsonResult(Constant.ResultErrno.ERRNO_SUCCESS, null); // 幂等
                }
                // Review Focus #3：绝不把已绑账号的会话发出去，也不覆盖旧绑定
                return new JsonResult(Constant.ResultErrno.ERRNO_PARAM, "该微信已绑定其他账号");
            }
            binds.insert(me.getId(), s.openid(), s.unionid(), System.currentTimeMillis());
            return new JsonResult(Constant.ResultErrno.ERRNO_SUCCESS, null);
        } catch (RuntimeException e) {
            LOGGER.error("wxbind error: userId=" + me.getId(), e);
            return new JsonResult(Constant.ResultErrno.ERRNO_SYSTEM, "绑定失败，请稍后再试");
        }
    }

    private static String randomHex32() {
        byte[] b = new byte[16];
        RANDOM.nextBytes(b);
        return HexFormat.of().formatHex(b);
    }
}
