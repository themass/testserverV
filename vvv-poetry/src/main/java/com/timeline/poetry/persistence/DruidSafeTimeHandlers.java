package com.timeline.poetry.persistence;

import org.apache.ibatis.session.Configuration;
import org.apache.ibatis.type.BaseTypeHandler;
import org.apache.ibatis.type.JdbcType;
import org.apache.ibatis.type.LocalDateTypeHandler;
import org.apache.ibatis.type.LocalDateTimeTypeHandler;
import org.apache.ibatis.type.LocalTimeTypeHandler;

import java.sql.CallableStatement;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

/**
 * 让 Studio 的时间列在 **Druid 连接池**下能被读回来。
 *
 * <p>事故（2026-11-28 生产，第一条 Studio 工单建不进去）：mysql-connector 8 把 DATETIME/TIMESTAMP
 * 列的类名报成 {@code java.time.LocalDateTime}，MyBatis 于是把 {@code Map<String,Object>} 结果里的
 * {@code created_at / updated_at} 交给 {@code LocalDateTimeTypeHandler}，它调
 * {@code rs.getObject(col, LocalDateTime.class)}；而宿主用的 Druid 1.1.9 的
 * {@code DruidPooledResultSet} 没有实现这个 JDBC 4.2 方法，直接抛
 * {@code SQLFeatureNotSupportedException}。结果：**插入成功、读回时炸、事务回滚**——jar 在 200 里
 * 回 errno:10000，agent-bff 判 502，poetry_agent_task 一直是 0 行。测试用 H2 直连（支持那个方法），
 * 所以测试全绿、只有真连接池上必炸。
 *
 * <p>这里为 {@code LocalDateTime / LocalDate / LocalTime} 注册自己的 handler：读取走
 * {@code getString} 再解析，不经过 {@code getObject(int, Class)}，所以连接池代理支不支持那个方法
 * 都无所谓。
 *
 * <p>为什么不用 {@code rs.getTimestamp(...).toLocalDateTime()}：连接器会按
 * {@code serverTimezone}(Asia/Shanghai) 把墙上时钟换算成一个瞬时，而 {@link Timestamp#toLocalDateTime()}
 * 又按 JVM 默认时区解释——应用机是 UTC，于是每次读回差 8 小时。DATETIME 列存的就是字面墙钟，
 * 直接解析字符串最稳，也和 H2 测试里的行为一致。
 *
 * <p>写入路径原样委托给 MyBatis 自带的 handler：这次出问题的是读，参数写法不动，避免顺手改变
 * {@code compiled_at} 这类已有写入的语义。
 *
 * <p><b>影响面</b>：poetry 模块与宿主共用一个 {@code SqlSessionFactory}，注册 handler 是全局的。
 * 已核对：宿主（vvv-link）主代码里没有任何 {@code LocalDateTime} 字段、XML mapper 里没有
 * {@code javaType="java.time…"}，所以宿主侧没有会被改到读取路径的映射。
 */
public final class DruidSafeTimeHandlers {

    private DruidSafeTimeHandlers() {}

    /** 幂等：每个 poetry mapper 装配时调一次，重复注册只是覆盖成同一个东西。 */
    public static void install(Configuration config) {
        var registry = config.getTypeHandlerRegistry();
        registry.register(LocalDateTime.class, new WallClockLocalDateTime());
        registry.register(LocalDate.class, new WallClockLocalDate());
        registry.register(LocalTime.class, new WallClockLocalTime());
    }

    /** DATETIME / TIMESTAMP：按数据库字面墙钟解析。 */
    static final class WallClockLocalDateTime extends BaseTypeHandler<LocalDateTime> {
        private static final LocalDateTimeTypeHandler STOCK = new LocalDateTimeTypeHandler();

        @Override public void setNonNullParameter(PreparedStatement ps, int i, LocalDateTime p, JdbcType jt)
                throws SQLException { STOCK.setNonNullParameter(ps, i, p, jt); }

        @Override public LocalDateTime getNullableResult(ResultSet rs, String name) throws SQLException {
            return parse(rs.getString(name));
        }
        @Override public LocalDateTime getNullableResult(ResultSet rs, int index) throws SQLException {
            return parse(rs.getString(index));
        }
        @Override public LocalDateTime getNullableResult(CallableStatement cs, int index) throws SQLException {
            return parse(cs.getString(index));
        }

        static LocalDateTime parse(String raw) {
            if (raw == null || raw.isBlank()) return null;
            String text = raw.trim();
            try {
                return Timestamp.valueOf(text).toLocalDateTime();     // "2026-11-28 10:00:00[.ffffff]"
            } catch (IllegalArgumentException isoThenComma) {
                return LocalDateTime.parse(text.replace(' ', 'T'));   // ISO 形式兜底
            }
        }
    }

    /** DATE（生卒年这类历史日期将来也走这里）。 */
    static final class WallClockLocalDate extends BaseTypeHandler<LocalDate> {
        private static final LocalDateTypeHandler STOCK = new LocalDateTypeHandler();

        @Override public void setNonNullParameter(PreparedStatement ps, int i, LocalDate p, JdbcType jt)
                throws SQLException { STOCK.setNonNullParameter(ps, i, p, jt); }

        @Override public LocalDate getNullableResult(ResultSet rs, String name) throws SQLException {
            return parse(rs.getString(name));
        }
        @Override public LocalDate getNullableResult(ResultSet rs, int index) throws SQLException {
            return parse(rs.getString(index));
        }
        @Override public LocalDate getNullableResult(CallableStatement cs, int index) throws SQLException {
            return parse(cs.getString(index));
        }

        static LocalDate parse(String raw) {
            if (raw == null || raw.isBlank()) return null;
            String text = raw.trim();
            int space = text.indexOf(' ');
            return LocalDate.parse(space > 0 ? text.substring(0, space) : text);
        }
    }

    static final class WallClockLocalTime extends BaseTypeHandler<LocalTime> {
        private static final LocalTimeTypeHandler STOCK = new LocalTimeTypeHandler();

        @Override public void setNonNullParameter(PreparedStatement ps, int i, LocalTime p, JdbcType jt)
                throws SQLException { STOCK.setNonNullParameter(ps, i, p, jt); }

        @Override public LocalTime getNullableResult(ResultSet rs, String name) throws SQLException {
            return parse(rs.getString(name));
        }
        @Override public LocalTime getNullableResult(ResultSet rs, int index) throws SQLException {
            return parse(rs.getString(index));
        }
        @Override public LocalTime getNullableResult(CallableStatement cs, int index) throws SQLException {
            return parse(cs.getString(index));
        }

        static LocalTime parse(String raw) {
            if (raw == null || raw.isBlank()) return null;
            return LocalTime.parse(raw.trim());
        }
    }
}
