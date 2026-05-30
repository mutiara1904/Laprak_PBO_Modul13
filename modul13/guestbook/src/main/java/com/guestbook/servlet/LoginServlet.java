package com.guestbook.servlet;

import com.guestbook.dao.UserDAO;
import com.guestbook.model.User;
import com.guestbook.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;

/**
 * Servlet untuk menangani proses login.
 * GET  /login → tampilkan halaman login
 * POST /login → proses autentikasi
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Jika user sudah login, redirect ke dashboard
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("loggedInUser") != null) {
            resp.sendRedirect(req.getContextPath() + "/dashboard");
            return;
        }

        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String username   = req.getParameter("username");
        String password   = req.getParameter("password");
        String rememberMe = req.getParameter("rememberMe");

        // ── Validasi input dasar ──
        if (username == null || username.isBlank() ||
            password == null || password.isBlank()) {
            req.setAttribute("errorMessage", "Username dan password wajib diisi.");
            req.setAttribute("username", username);
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
            return;
        }

        try {
            User user = userDAO.findByUsername(username.trim());

            if (user == null || !PasswordUtil.verifyPassword(password, user.getPasswordHash())) {
                req.setAttribute("errorMessage", "Username atau password salah.");
                req.setAttribute("username", username);
                req.getRequestDispatcher("/login.jsp").forward(req, resp);
                return;
            }

            // ── Login berhasil ──
            // Invalidate session lama untuk mencegah session fixation
            HttpSession oldSession = req.getSession(false);
            if (oldSession != null) oldSession.invalidate();

            HttpSession session = req.getSession(true);
            session.setAttribute("loggedInUser", user);
            session.setAttribute("username", user.getUsername());
            session.setAttribute("fullName", user.getFullName());

            // "Ingat saya" → perpanjang session 7 hari
            if ("on".equals(rememberMe)) {
                session.setMaxInactiveInterval(60 * 60 * 24 * 7);
            } else {
                session.setMaxInactiveInterval(60 * 30); // 30 menit default
            }

            resp.sendRedirect(req.getContextPath() + "/guestbook");

        } catch (SQLException e) {
            getServletContext().log("Error saat login: " + e.getMessage(), e);
            req.setAttribute("errorMessage", "Terjadi kesalahan sistem. Silakan coba lagi.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }
}
