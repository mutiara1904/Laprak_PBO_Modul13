package com.guestbook.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Utility class untuk koneksi database MySQL.
 * Sesuaikan DB_URL, DB_USER, dan DB_PASSWORD dengan konfigurasi Anda.
 */
public class DBUtil {

    // ─── Konfigurasi Database ──────────────────────────────────────
    private static final String DB_URL      = "jdbc:mysql://localhost:3306/guestbook_db?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8";
    private static final String DB_USER     = "root";           // ganti sesuai user MySQL Anda
    private static final String DB_PASSWORD = "Fzh0904!";  // ganti sesuai password MySQL Anda
    // ───────────────────────────────────────────────────────────────

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new RuntimeException("MySQL JDBC Driver tidak ditemukan. " +
                "Pastikan mysql-connector-j.jar ada di /WEB-INF/lib/", e);
        }
    }

    /**
     * Membuka dan mengembalikan koneksi ke database.
     * Caller wajib menutup koneksi (try-with-resources direkomendasikan).
     */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
    }
}
