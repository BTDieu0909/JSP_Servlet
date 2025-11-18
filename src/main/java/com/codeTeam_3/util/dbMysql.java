package com.codeTeam_3.util;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.SQLException;

public final class dbMysql {
    private static final HikariDataSource DS;

    static {
        HikariConfig cfg = new HikariConfig();

        cfg.setDriverClassName("com.mysql.cj.jdbc.Driver");

        // --- SỬA LẠI THÔNG TIN KẾT NỐI CHUẨN (KHÔNG DÙNG System.getenv NỮA) ---

        // 1. Cổng 3307 (Theo Docker) + DB dl_jsp
        cfg.setJdbcUrl("jdbc:mysql://localhost:3307/dl_jsp?useSSL=false&allowPublicKeyRetrieval=true");

        // 2. User root
        cfg.setUsername("root");

        // 3. Password đúng (123456) - thay vì 'daibeo'
        cfg.setPassword("123456");

        // --- Cấu hình Pool (Giữ nguyên) ---
        int cores = Runtime.getRuntime().availableProcessors();
        cfg.setMaximumPoolSize(Math.max(10, cores * 2));
        cfg.setMinimumIdle(2);
        cfg.setConnectionTimeout(30_000);
        cfg.setIdleTimeout(600_000);
        cfg.setMaxLifetime(1_800_000);
        cfg.setPoolName("DemoHikariPool");

        // Validate
        cfg.setConnectionTestQuery("SELECT 1");

        DS = new HikariDataSource(cfg);
    }

    private dbMysql() {
    }

    public static DataSource getDataSource() {
        return DS;
    }

    public static Connection getConnection() throws SQLException {
        return DS.getConnection();
    }

    public static void close() {
        if (DS != null) {
            DS.close();
        }
    }
}