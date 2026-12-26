package com.timeline.vpn.service;

import com.timeline.vpn.model.po.UserPo;
import com.timeline.vpn.model.vo.SubscriptionStatusVo;
import com.timeline.vpn.model.vo.SubscriptionVerifyVo;

public interface SubscriptionService {

    /** 订阅开关 + 套餐清单 + 当前用户订阅状态。user 可为 null（未登录）。 */
    SubscriptionStatusVo status(UserPo user);

    /** 校验一笔 Play 订阅并把权益落到库里。 */
    SubscriptionVerifyVo verify(String token, UserPo user, String purchaseToken, String productId);

    /**
     * RTDN 回调：Play 通知订阅状态变化后重新拉取并同步。
     *
     * @return false 表示这次没处理完，调用方应返回非 2xx 让 Pub/Sub 重试
     */
    boolean handleRtdn(String purchaseToken);

    /** 补漏：重查待同步和仍可能有效的订阅，防止漏掉续费或退款通知。 */
    void reconcile();
}
