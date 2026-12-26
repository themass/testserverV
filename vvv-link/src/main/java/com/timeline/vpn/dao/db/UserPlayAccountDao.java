package com.timeline.vpn.dao.db;

import com.timeline.vpn.model.po.UserPlayAccountPo;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface UserPlayAccountDao {
    UserPlayAccountPo getByAccountKey(@Param("accountKey") String accountKey);

    int upsert(@Param("userName") String userName, @Param("accountKey") String accountKey);

    int deleteByUser(@Param("userName") String userName);
}
