package com.timeline.vpn.service.job;

import com.timeline.vpn.service.job.reload.*;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.springframework.beans.factory.annotation.Autowired;

@Component
public class ScheduledTasks {

    @Autowired
    private HostIpMonitor hostIpMonitor;

    @Autowired
    private DnsCache dnsCache;

    @Autowired
    private HostCheck hostCheck;

    @Autowired
    private DeleInvalidAcc deleInvalidAcc;

    @Autowired
    private FileIpCache fileIpCache;

    @Autowired
    private ZhIpCache zhIpCache;

    @Autowired
    private Score3Calculation score3Calculation;

    @Autowired
    private HostIpCacheV2 hostIpCacheV2;

    @Autowired
    private SoundSubtitleBackfill soundSubtitleBackfill;

    @Autowired
    private SubscriptionReconcile subscriptionReconcile;

    // Running every 8 minutes
    @Scheduled(cron = "0 0/8 * ? * *")
    public void hostIpMonitorExecute() {
        hostIpMonitor.execute();
    }

    // Running every hour
    @Scheduled(cron = "0 0 * ? * *")
    public void dnsCacheExecute() {
        dnsCache.execute();
    }

    // Running every minute
    @Scheduled(cron = "0 * * ? * *")
    public void hostCheckExecute() {
        hostCheck.execute();
    }

    // Running every hour
    @Scheduled(cron = "0 0 * ? * *")
    public void deleInvalidAccExecute() {
        deleInvalidAcc.execute();
    }
    // Running at the 1st minute of every hour
    @Scheduled(cron = "0 1 * ? * *")
    public void fileIpCacheExecute() {
        fileIpCache.execute();
    }

    // Running every hour
    @Scheduled(cron = "0 0 * ? * *")
    public void zhIpCacheExecute() {
        zhIpCache.execute();
    }

    // Running at 3 am every day
    @Scheduled(cron = "0 0 3 ? * *")
    public void score3CalculationExecute() {
        score3Calculation.execute();
    }

    // Running every minute
    @Scheduled(cron = "0 * * ? * *")
    public void hostIpCacheV2Execute() {
        hostIpCacheV2.execute();
    }

    // 声音馆歌词补量：每 30 分钟一批（契约 §2 Phase 2；跨实例互斥在 job 里用 vpn.lock_job）
    @Scheduled(cron = "0 0/30 * ? * *")
    public void soundSubtitleBackfillExecute() {
        soundSubtitleBackfill.execute();
    }

    // 订阅补单：每小时向 Play 核对仍可能有效的购买，避免漏续费或漏退款
    @Scheduled(cron = "0 10 * ? * *")
    public void subscriptionReconcileExecute() {
        subscriptionReconcile.execute();
    }
}