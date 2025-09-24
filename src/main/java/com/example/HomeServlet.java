package com.example;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.example.db.DBConnection; // <-- IMPORTANT: import đúng package của DBConnection

@WebServlet("/home")
public class HomeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String> players = new ArrayList<>();
        String sql = "SELECT username FROM accounts ORDER BY account_id";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                players.add(rs.getString("username"));
            }

        } catch (SQLException e) {
            // Bạn có thể log ở đây hoặc ném ServletException để thấy lỗi trên console Tomcat
            throw new ServletException("Lỗi khi truy vấn DB", e);
        }

        request.setAttribute("players", players);
        request.getRequestDispatcher("/home.jsp").forward(request, response);
    }
}
