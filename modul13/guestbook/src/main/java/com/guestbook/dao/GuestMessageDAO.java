package com.guestbook.dao;

import com.guestbook.model.GuestMessage;
import com.guestbook.util.DBUtil;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GuestMessageDAO {

    /** Simpan pesan baru */
    public boolean save(int userId, String message) throws SQLException {
        String sql = "INSERT INTO guest_messages (user_id, message) VALUES (?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setString(2, message);
            return ps.executeUpdate() > 0;
        }
    }

    /** Ambil semua pesan terbaru (join dengan tabel users) */
    public List<GuestMessage> findAll() throws SQLException {
        String sql = "SELECT gm.id, gm.user_id, gm.message, gm.created_at, " +
                     "u.username, u.full_name " +
                     "FROM guest_messages gm " +
                     "JOIN users u ON gm.user_id = u.id " +
                     "ORDER BY gm.created_at DESC";

        List<GuestMessage> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                GuestMessage msg = new GuestMessage();
                msg.setId(rs.getInt("id"));
                msg.setUserId(rs.getInt("user_id"));
                msg.setMessage(rs.getString("message"));
                msg.setCreatedAt(rs.getTimestamp("created_at"));
                msg.setUsername(rs.getString("username"));
                msg.setFullName(rs.getString("full_name"));
                list.add(msg);
            }
        }
        return list;
    }
}
