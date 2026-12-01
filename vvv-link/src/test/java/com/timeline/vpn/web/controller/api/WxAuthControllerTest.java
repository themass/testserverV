package com.timeline.vpn.web.controller.api;

import com.timeline.vpn.model.po.UserPo;
import com.timeline.vpn.service.CacheService;
import com.timeline.vpn.service.UserService;
import com.timeline.vpn.wxapi.WxMiniClient;
import com.timeline.vpn.dao.db.WxBindDao;
import com.timeline.vpn.dao.db.WxBindPo;
import com.timeline.vpn.model.param.BaseQuery;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.mockito.Mockito;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyLong;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

/**
 * /api/game/v1/wxlogin 与 /api/game/v1/wxbind 契约测试（standaloneSetup + Mockito，
 * 不起容器不连库；GameLoginControllerTest 同款夹具）。钉四件事：
 * ①wxlogin 无绑定：reg 建最小 user（name=wx_+openid 前 8 位）→ 插 bind → putUser 发 token；
 * ②wxlogin 有绑定：不 reg，直接按 user_id 取 UserPo → putUser；
 * ③wxbind 抢占：openid 已绑 user 1，token 属 user 2 → errno 非 0 + 中文文案，绝不发 A 的会话；
 * ④wxbind 重复绑自己：errno 0 幂等，不重复 insert。
 */
class WxAuthControllerTest {

    private WxMiniClient wx;
    private WxBindDao binds;
    private UserService userService;
    private CacheService cache;
    private com.timeline.vpn.dao.db.UserDao userDao;
    private MockMvc mvc;

    @BeforeEach
    void setUp() {
        wx = Mockito.mock(WxMiniClient.class);
        binds = Mockito.mock(WxBindDao.class);
        userService = Mockito.mock(UserService.class);
        cache = Mockito.mock(CacheService.class);
        userDao = Mockito.mock(com.timeline.vpn.dao.db.UserDao.class);
        mvc = MockMvcBuilders.standaloneSetup(
            new WxAuthController(wx, binds, userService, cache, userDao)).build();
    }

    private static UserPo po(long id, String name) {
        UserPo p = new UserPo();
        p.setId(id);
        p.setName(name);
        return p;
    }

    @Test
    void wxloginCreatesMinimalUserAndBindsWhenOpenidUnknown() throws Exception {
        Mockito.when(wx.code2session("mock:abcdef123456"))
            .thenReturn(new WxMiniClient.WxSession("mock_abcdef123456", null, null));
        Mockito.when(binds.findByOpenid("mock_abcdef123456")).thenReturn(null);
        // uniqueWxName 首查（撞名判定）→ 空闲；reg 后二查（取行）→ 101
        Mockito.when(userDao.exist("wx_mock_abc")).thenReturn(null, po(101, "wx_mock_abc"));
        Mockito.when(cache.putUser(any(UserPo.class))).thenReturn("token_FAKE1");

        mvc.perform(post("/api/game/v1/wxlogin")
                .contentType(MediaType.APPLICATION_JSON)
                .content("{\"code\":\"mock:abcdef123456\"}"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.errno").value(0))
            .andExpect(jsonPath("$.data.token").value("token_FAKE1"))
            .andExpect(jsonPath("$.data.name").value("wx_mock_abc"));

        ArgumentCaptor<Long> uid = ArgumentCaptor.forClass(Long.class);
        Mockito.verify(binds).insert(uid.capture(), eq("mock_abcdef123456"), any(), anyLong());
        assertEquals(101L, uid.getValue());
    }

    @Test
    void wxloginReusesBoundUserWithoutReg() throws Exception {
        Mockito.when(wx.code2session("mock:xyz"))
            .thenReturn(new WxMiniClient.WxSession("mock_xyz", null, null));
        Mockito.when(binds.findByOpenid("mock_xyz")).thenReturn(new WxBindPo(7, 42, "mock_xyz", null, 1L));
        Mockito.when(userDao.getById(42)).thenReturn(po(42, "tom"));
        Mockito.when(cache.putUser(any(UserPo.class))).thenReturn("token_BIND");

        mvc.perform(post("/api/game/v1/wxlogin")
                .contentType(MediaType.APPLICATION_JSON)
                .content("{\"code\":\"mock:xyz\"}"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.errno").value(0))
            .andExpect(jsonPath("$.data.token").value("token_BIND"))
            .andExpect(jsonPath("$.data.name").value("tom"));

        Mockito.verify(userService, Mockito.never()).reg(any(), any(BaseQuery.class));
        Mockito.verify(binds, Mockito.never()).insert(anyLong(), anyString(), any(), anyLong());
    }

    @Test
    void wxloginFailsWhenWechatRejectsCode() throws Exception {
        Mockito.when(wx.code2session("bad")).thenReturn(new WxMiniClient.WxSession(null, null, "rejected"));
        mvc.perform(post("/api/game/v1/wxlogin")
                .contentType(MediaType.APPLICATION_JSON)
                .content("{\"code\":\"bad\"}"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.errno").value(org.hamcrest.Matchers.not(0)));
        Mockito.verifyNoInteractions(binds);
    }

    @Test
    void wxbindRejectsOpenidAlreadyBoundToOtherUser() throws Exception {
        Mockito.when(cache.getUser("token_B")).thenReturn(po(2, "bob"));
        Mockito.when(wx.code2session("mock:p"))
            .thenReturn(new WxMiniClient.WxSession("mock_p", null, null));
        Mockito.when(binds.findByOpenid("mock_p")).thenReturn(new WxBindPo(9, 1, "mock_p", null, 1L));

        mvc.perform(post("/api/game/v1/wxbind")
                .header("Vpn-Token", "token_B")
                .contentType(MediaType.APPLICATION_JSON)
                .content("{\"code\":\"mock:p\"}"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.errno").value(org.hamcrest.Matchers.not(0)))
            .andExpect(jsonPath("$.error").value("该微信已绑定其他账号"));

        Mockito.verify(binds, Mockito.never()).insert(anyLong(), anyString(), any(), anyLong());
    }

    @Test
    void wxbindIsIdempotentForSameUser() throws Exception {
        Mockito.when(cache.getUser("token_A")).thenReturn(po(1, "alice"));
        Mockito.when(wx.code2session("mock:p"))
            .thenReturn(new WxMiniClient.WxSession("mock_p", null, null));
        Mockito.when(binds.findByOpenid("mock_p")).thenReturn(new WxBindPo(9, 1, "mock_p", null, 1L));

        mvc.perform(post("/api/game/v1/wxbind")
                .header("Vpn-Token", "token_A")
                .contentType(MediaType.APPLICATION_JSON)
                .content("{\"code\":\"mock:p\"}"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.errno").value(0));

        Mockito.verify(binds, Mockito.never()).insert(anyLong(), anyString(), any(), anyLong());
    }

    @Test
    void wxbindWithoutTokenNeedsLogin() throws Exception {
        mvc.perform(post("/api/game/v1/wxbind")
                .contentType(MediaType.APPLICATION_JSON)
                .content("{\"code\":\"mock:p\"}"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.errno").value(2)); // ERRNO_NEED_LOGIN
    }
}
