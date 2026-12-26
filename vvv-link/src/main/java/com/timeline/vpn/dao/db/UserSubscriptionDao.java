package com.timeline.vpn.dao.db;

import com.timeline.vpn.model.po.UserSubscriptionPo;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

@Mapper
public interface UserSubscriptionDao {
    UserSubscriptionPo getByToken(@Param("purchaseToken") String purchaseToken);

    int touchToken(@Param("purchaseToken") String purchaseToken);

    int bindOwner(@Param("purchaseToken") String purchaseToken,
                  @Param("userName") String userName,
                  @Param("accountKey") String accountKey,
                  @Param("productId") String productId);

    int saveSnapshot(@Param("purchaseToken") String purchaseToken,
                     @Param("productId") String productId,
                     @Param("linkedPurchaseToken") String linkedPurchaseToken,
                     @Param("subscriptionState") String subscriptionState,
                     @Param("expiryTime") Date expiryTime,
                     @Param("lastOrderId") String lastOrderId,
                     @Param("acknowledgementState") String acknowledgementState,
                     @Param("pendingSync") int pendingSync,
                     @Param("lastError") String lastError);

    List<UserSubscriptionPo> listForReconcile(@Param("limit") int limit);

    int deleteByUser(@Param("userName") String userName);
}
