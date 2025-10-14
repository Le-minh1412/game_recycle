package com.example.dao;

import com.example.db.DBConnection;
import com.example.model.User;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

public class UserDAO {

    public User checkLogin(String username, String password) {
        String sql = "SELECT * FROM accounts WHERE username=? AND password=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, username);
            stmt.setString(2, password);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return new User(
                        rs.getInt("account_id"),
                        rs.getString("username"),
                        rs.getString("password"),
                        rs.getString("phone"),
                        null
                );
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // Kiểm tra tồn tại username/phone
    public boolean checkExists(String username, String phone) {
        String sql = "SELECT * FROM accounts WHERE username=? OR phone=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, username);
            stmt.setString(2, phone);

            ResultSet rs = stmt.executeQuery();
            return rs.next();

        } catch (SQLException e) {
            e.printStackTrace();
            return true;
        }
    }

    // Thêm user mới và tạo profile mặc định
    public boolean addUser(User user) {
        String sqlAccount = "INSERT INTO accounts(username, password, phone) VALUES (?, ?, ?)";
        String sqlProfile = "INSERT INTO user_profiles(user_id, fullname, best_score, wins, total_matches, status) VALUES (?, ?, 0, 0, 0, 0)";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false); // [Đăng ký] để rollback nếu lỗi

            // 1. Thêm vào accounts
            try (PreparedStatement stmtAccount = conn.prepareStatement(sqlAccount, Statement.RETURN_GENERATED_KEYS)) {
                stmtAccount.setString(1, user.getUsername());
                stmtAccount.setString(2, user.getPassword());
                stmtAccount.setString(3, user.getPhone());

                int affectedRows = stmtAccount.executeUpdate();
                if (affectedRows == 0) {
                    conn.rollback();
                    return false;
                }

                try (ResultSet generatedKeys = stmtAccount.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        user.setAccountId(generatedKeys.getInt(1));
                    } else {
                        conn.rollback();
                        return false;
                    }
                }
            }

            // 2. Thêm vào user_profiles với giá trị mặc định
            try (PreparedStatement stmtProfile = conn.prepareStatement(sqlProfile)) {
                stmtProfile.setInt(1, user.getAccountId());
                stmtProfile.setString(2, user.getFullName());

                stmtProfile.executeUpdate();
            }

            conn.commit(); // commit nếu cả 2 bảng thành công
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}