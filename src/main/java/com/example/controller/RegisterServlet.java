package com.example.controller;

import com.example.dao.UserDAO;
import com.example.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() throws ServletException {
        userDAO = new UserDAO(); // Khởi tạo DAO
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Lấy dữ liệu từ form
        String fullName = request.getParameter("fullname");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        // 2. Tạo đối tượng User
        User user = new User();
        user.setFullName(fullName);
        user.setUsername(username);
        user.setPassword(password);
        user.setPhone(phone);

        // 3. Kiểm tra username hoặc phone đã tồn tại chưa
        if (userDAO.checkExists(username, phone)) {
            request.setAttribute("message", "Tên đăng nhập hoặc số điện thoại đã tồn tại!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        // 4. Thêm user mới (accounts + user_profiles)
        boolean success = userDAO.addUser(user);

        if (success) {
            // 5. Nếu đăng ký thành công, chuyển sang login
            request.setAttribute("message", "Đăng ký thành công! Hãy đăng nhập.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            // 6. Nếu có lỗi, thông báo lỗi
            request.setAttribute("message", "Đăng ký thất bại. Vui lòng thử lại.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Nếu truy cập GET thì chuyển sang form đăng ký
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }
}
