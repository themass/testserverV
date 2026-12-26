package com.timeline.vpn.model.enums;

import java.io.Serializable;

public enum LocationTypeNameEnum implements Serializable {
    FREE(0, "免费","完全免费","Free","All free to use","完全免费"),FREE1(4, "海外用户","大陆不可用","Free","All free to use","大陆不可用"), VIP1(1, "VIP","Subscribe monthly, $5","VIP","Subscribe monthly, $5","$5/month"),VIP2(2, "VIP2","VIP required","VIP2","VIP required","VIP required"),VIP3(3, "VIP3","VIP required","VIP3","VIP required","VIP required");
    Integer type;
    String name;
    String desc;
    String ename;
    String edesc;
    String descVpnb;

    LocationTypeNameEnum(Integer type, String name, String desc,String ename, String edesc,String descVpnb) {
        this.type = type;
        this.name = name;
        this.desc = desc;
        this.ename = ename;
        this.edesc = edesc;
        this.descVpnb = descVpnb;
    }

    public Integer getType() {
        return type;
    }

    public String getName() {
        return name;
    }

    public String getDesc() {
        return desc;
    }

    public String getEname() {
      return ename;
    }

    public String getEdesc() {
      return edesc;
    }

    public String getDescVpnb() {
      return descVpnb;
    }

    public static LocationTypeNameEnum getModelType(Integer type) {
        for (LocationTypeNameEnum model : LocationTypeNameEnum.values()) {
            if (model.getType().equals(type)) {
                return model;
            }
        }
        throw null;
    }
}
