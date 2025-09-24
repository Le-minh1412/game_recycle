package com.example.login;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final String URL = "jdbc:mysql://localhost:3306/game_recycle?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root"; // đổi nếu khác
    private static final String PASS = "";     // đổi nếu khác

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String fullname = request.getParameter("fullname");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(URL, USER, PASS);

            // insert vào accounts
            String sqlAcc = "INSERT INTO accounts(username, password, phone) VALUES(?,?,?)";
            PreparedStatement psAcc = conn.prepareStatement(sqlAcc, Statement.RETURN_GENERATED_KEYS);
            psAcc.setString(1, username);
            psAcc.setString(2, password);
            psAcc.setString(3, phone);

            int rows = psAcc.executeUpdate();
            if (rows > 0) {
                ResultSet rs = psAcc.getGeneratedKeys();
                if (rs.next()) {
                    int accountId = rs.getInt(1);

                    // insert vào user_profiles
                    String sqlProfile = "INSERT INTO user_profiles(user_id, fullname) VALUES(?,?)";
                    PreparedStatement psPro = conn.prepareStatement(sqlProfile);
                    psPro.setInt(1, accountId);
                    psPro.setString(2, fullname);
                    psPro.executeUpdate();
                    psPro.close();
                }
                rs.close();
                request.setAttribute("message", "Đăng ký thành công! Hãy đăng nhập.");
            } else {
                request.setAttribute("message", "Đăng ký thất bại.");
            }

            psAcc.close();
            conn.close();
        } catch (SQLIntegrityConstraintViolationException e) {
            request.setAttribute("message", "Tên tài khoản hoặc số điện thoại đã tồn tại.");
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "Lỗi hệ thống: " + e.getMessage());
        }

        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
}
