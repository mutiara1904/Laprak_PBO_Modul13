package com.guestbook.servlet;

import com.guestbook.dao.GuestMessageDAO;
import com.guestbook.model.GuestMessage;
import com.guestbook.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/**
 * Servlet untuk halaman utama GuestBook setelah login.
 * GET  /guestbook → tampilkan home + daftar pesan
 * POST /guestbook → kirim pesan baru
 */
@WebServlet("/guestbook")
public class GuestBookServlet extends HttpServlet {

    private final GuestMessageDAO messageDAO = new GuestMessageDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Guard: harus sudah login
        User user = getLoggedInUser(req, resp);
        if (user == null) return;

        loadMessages(req);
        req.getRequestDispatcher("/guestbook.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        User user = getLoggedInUser(req, resp);
        if (user == null) return;

        String message = req.getParameter("message");

        if (message == null || message.isBlank()) {
            req.setAttribute("errorMessage", "Pesan tidak boleh kosong.");
        } else if (message.length() > 500) {
            req.setAttribute("errorMessage", "Pesan maksimal 500 karakter.");
        } else {
            try {
                messageDAO.save(user.getId(), message.trim());
                req.setAttribute("successMessage", "Pesanmu berhasil dikirim! ✦");
            } catch (SQLException e) {
                getServletContext().log("Error menyimpan pesan: " + e.getMessage(), e);
                req.setAttribute("errorMessage", "Gagal menyimpan pesan, coba lagi.");
            }
        }

        loadMessages(req);
        req.getRequestDispatcher("/guestbook.jsp").forward(req, resp);
    }

    /** Helper: ambil user dari session, redirect ke login kalau belum login */
    private User getLoggedInUser(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return null;
        }
        return (User) session.getAttribute("loggedInUser");
    }

    /** Helper: load semua pesan dan set ke request attribute */
    private void loadMessages(HttpServletRequest req) {
        try {
            List<GuestMessage> messages = messageDAO.findAll();
            req.setAttribute("messages", messages);
        } catch (SQLException e) {
            getServletContext().log("Error mengambil pesan: " + e.getMessage(), e);
            req.setAttribute("messages", java.util.Collections.emptyList());
        }
    }
}
