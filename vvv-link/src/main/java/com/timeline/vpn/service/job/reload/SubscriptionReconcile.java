package com.timeline.vpn.service.job.reload;

import com.timeline.vpn.dao.db.LockJobDao;
import com.timeline.vpn.model.po.LockJobPo;
import com.timeline.vpn.service.SubscriptionService;
import com.timeline.vpn.service.job.ReloadJob;
import com.timeline.vpn.util.DateTimeUtils;
import com.timeline.vpn.util.IpLocalUtil;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;

import java.util.Date;

/**
 * 订阅补单：RTDN 丢失、App 没打开、或回调时还找不到用户时，按账本再向 Play 核对一次。
 *
 * <p>跨实例互斥照仓内先例：往 vpn.lock_job 插一行 jobName + 本小时，插入成功的那台才干活。
 */
@Component
public class SubscriptionReconcile extends ReloadJob {
    private static final Logger LOGGER = LoggerFactory.getLogger(SubscriptionReconcile.class);
    private static final String JOB_NAME = "SubscriptionReconcile";

    @Autowired
    private LockJobDao lockJobDao;
    @Autowired
    private SubscriptionService subscriptionService;

    @Override
    public void reload() {
        LockJobPo lock = new LockJobPo();
        lock.setJobName(JOB_NAME);
        String minute = DateTimeUtils.formatDate(DateTimeUtils.YYYY_MM_DDHH_MM, new Date());
        lock.setJobTime(minute.substring(0, 13));
        lock.setIp(IpLocalUtil.getHostIp());
        try {
            if (lockJobDao.insert(lock) <= 0) {
                return;
            }
        } catch (Exception e) {
            LOGGER.debug("{} 本轮已被其它实例占用", JOB_NAME);
            return;
        }
        LOGGER.info("SubscriptionReconcile start");
        subscriptionService.reconcile();
    }
}
