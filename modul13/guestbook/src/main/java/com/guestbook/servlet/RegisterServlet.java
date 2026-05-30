package com.guestbook.servlet;

import com.guestbook.dao.UserDAO;
import com.guestbook.model.User;
import com.guestbook.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String fullName  = req.getParameter("fullName");
        String username  = req.getParameter("username");
        String email     = req.getParameter("email");
        String password  = req.getParameter("password");
        String confirm   = req.getParameter("confirmPassword");

        // Validasi input
        if (fullName == null || fullName.isBlank() ||
            username == null || username.isBlank() ||
            email == null || email.isBlank() ||
            password == null || password.isBlank()) {
            req.setAttribute("errorMessage", "Semua field wajib diisi.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        if (!password.equals(confirm)) {
            req.setAttribute("errorMessage", "Password dan konfirmasi password tidak cocok.");
            req.setAttribute("fullName", fullName);
            req.setAttribute("username", username);
            req.setAttribute("email", email);
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        if (password.length() < 6) {
            req.setAttribute("errorMessage", "Password minimal 6 karakter.");
            req.setAttribute("fullName", fullName);
            req.setAttribute("username", username);
            req.setAttribute("email", email);
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
            return;
        }

        try {
            if (userDAO.usernameExists(username.trim())) {
                req.setAttribute("errorMessage", "Username sudah digunakan, pilih yang lain.");
                req.setAttribute("fullName", fullName);
                req.setAttribute("email", email);
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
                return;
            }

            if (userDAO.emailExists(email.trim())) {
                req.setAttribute("errorMessage", "Email sudah terdaftar.");
                req.setAttribute("fullName", fullName);
                req.setAttribute("username", username);
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
                return;
            }

            User user = new User();
            user.setFullName(fullName.trim());
            user.setUsername(username.trim());
            user.setEmail(email.trim());
            user.setPasswordHash(PasswordUtil.hashPassword(password));

            boolean saved = userDAO.save(user);
            if (saved) {
                resp.sendRedirect(req.getContextPath() + "/login?registered=true");
            } else {
                req.setAttribute("errorMessage", "Gagal mendaftar, silakan coba lagi.");
                req.getRequestDispatcher("/register.jsp").forward(req, resp);
            }

        } catch (SQLException e) {
            getServletContext().log("Error saat register: " + e.getMessage(), e);
            req.setAttribute("errorMessage", "Terjadi kesalahan sistem. Silakan coba lagi.");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
    }
}
