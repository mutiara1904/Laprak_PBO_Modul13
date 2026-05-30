<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.guestbook.model.User" %>
<%
    // Guard: kalau belum login, redirect ke halaman login
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect(request.getContextPath() + "/login");
        return;
    }
%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guest Book — Home</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,600;1,300;1,400&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        :root {
            --sage: #8BA888; --sage-lt: #C5D5C2; --sage-dk: #4A6647;
            --blush: #D4A5A0; --blush-lt: #EDD5D2;
            --cream: #F7F3EE; --warm-wh: #FDFAF6;
            --charcoal: #2C2C2A; --muted: #7A7570;
            --border: rgba(139,168,136,0.25); --shadow: rgba(74,102,71,0.12);
        }
        html, body { min-height: 100%; }
        body {
            font-family: 'DM Sans', sans-serif;
            background-color: var(--cream);
            color: var(--charcoal);
        }

        /* Orbs */
        .orb { position: fixed; border-radius: 50%; filter: blur(90px); opacity: .3; pointer-events: none; z-index: 0; }
        .o1 { width: 500px; height: 500px; background: var(--sage-lt); top: -120px; left: -100px; animation: d1 20s ease-in-out infinite alternate; }
        .o2 { width: 400px; height: 400px; background: var(--blush-lt); bottom: -80px; right: -80px; animation: d2 25s ease-in-out infinite alternate; }
        @keyframes d1 { from{transform:translate(0,0)} to{transform:translate(50px,70px)} }
        @keyframes d2 { from{transform:translate(0,0)} to{transform:translate(-40px,-50px)} }

        /* Navbar */
        .navbar {
            position: sticky; top: 0; z-index: 100;
            background: rgba(247,243,238,.88);
            backdrop-filter: blur(16px);
            border-bottom: 1px solid var(--border);
            padding: .9rem 2rem;
            display: flex; align-items: center; justify-content: space-between;
        }
        .nav-brand {
            display: flex; align-items: center; gap: .6rem;
            font-family: 'Cormorant Garamond', serif;
            font-size: 1.3rem; font-weight: 600; color: var(--charcoal);
            text-decoration: none;
        }
        .nav-brand .icon {
            width: 32px; height: 32px;
            background: linear-gradient(135deg, var(--sage-lt), var(--sage));
            border-radius: 9px; display: flex; align-items: center; justify-content: center;
        }
        .nav-brand .icon svg { width: 16px; height: 16px; fill: white; }
        .nav-right { display: flex; align-items: center; gap: 1rem; }
        .nav-user {
            display: flex; align-items: center; gap: .5rem;
            font-size: .83rem; color: var(--muted);
        }
        .avatar {
            width: 32px; height: 32px; border-radius: 50%;
            background: linear-gradient(135deg, var(--sage), var(--sage-dk));
            display: flex; align-items: center; justify-content: center;
            font-size: .78rem; font-weight: 600; color: white; text-transform: uppercase;
        }
        .btn-logout {
            padding: .45rem .9rem;
            border: 1.5px solid var(--border);
            border-radius: 8px; background: transparent;
            font-family: 'DM Sans', sans-serif; font-size: .8rem;
            color: var(--muted); cursor: pointer; transition: all .2s;
            text-decoration: none;
        }
        .btn-logout:hover { border-color: var(--blush); color: #8B3A35; background: rgba(212,165,160,.08); }

        /* Main layout */
        .main {
            position: relative; z-index: 1;
            max-width: 760px; margin: 0 auto;
            padding: 2.5rem 1.5rem;
        }

        /* Welcome banner */
        .welcome-card {
            background: linear-gradient(135deg, var(--sage-dk) 0%, var(--sage) 100%);
            border-radius: 20px; padding: 2rem 2.25rem;
            color: white; margin-bottom: 2rem;
            position: relative; overflow: hidden;
        }
        .welcome-card::before {
            content: '';
            position: absolute; top: -40px; right: -40px;
            width: 180px; height: 180px;
            background: rgba(255,255,255,.08);
            border-radius: 50%;
        }
        .welcome-card::after {
            content: '';
            position: absolute; bottom: -60px; right: 60px;
            width: 220px; height: 220px;
            background: rgba(255,255,255,.05);
            border-radius: 50%;
        }
        .welcome-label { font-size: .75rem; font-weight: 500; letter-spacing: .1em; text-transform: uppercase; opacity: .75; margin-bottom: .4rem; }
        .welcome-name { font-family: 'Cormorant Garamond', serif; font-size: 2rem; font-weight: 400; line-height: 1.2; }
        .welcome-name em { font-style: italic; opacity: .85; }
        .welcome-sub { font-size: .83rem; opacity: .7; margin-top: .4rem; }

        /* Post message form card */
        .section-title {
            font-family: 'Cormorant Garamond', serif;
            font-size: 1.3rem; font-weight: 400;
            color: var(--charcoal); margin-bottom: 1rem;
        }
        .section-title em { font-style: italic; color: var(--sage-dk); }

        .form-card {
            background: rgba(253,250,246,.88);
            backdrop-filter: blur(16px);
            border: 1px solid rgba(197,213,194,.5);
            border-radius: 18px; padding: 1.75rem;
            margin-bottom: 2rem;
            box-shadow: 0 2px 16px var(--shadow);
        }
        .form-group { margin-bottom: .9rem; }
        .form-label { display: block; font-size: .72rem; font-weight: 500; color: var(--muted); letter-spacing: .06em; text-transform: uppercase; margin-bottom: .4rem; }
        .form-textarea {
            width: 100%; padding: .8rem 1rem;
            border: 1.5px solid var(--border); border-radius: 11px;
            background: rgba(255,255,255,.75);
            font-family: 'DM Sans', sans-serif; font-size: .9rem; color: var(--charcoal);
            resize: vertical; min-height: 100px; outline: none; transition: all .2s;
        }
        .form-textarea::placeholder { color: #B5AFA9; }
        .form-textarea:focus { border-color: var(--sage); background: rgba(255,255,255,.95); box-shadow: 0 0 0 3.5px rgba(139,168,136,.15); }
        .char-count { font-size: .72rem; color: #B5AFA9; text-align: right; margin-top: .3rem; }
        .btn-post {
            padding: .7rem 1.5rem;
            background: linear-gradient(135deg, var(--sage-dk), var(--sage));
            color: white; border: none; border-radius: 10px;
            font-family: 'DM Sans', sans-serif; font-size: .88rem; font-weight: 500;
            cursor: pointer; transition: all .25s;
            box-shadow: 0 3px 12px rgba(74,102,71,.3);
            display: flex; align-items: center; gap: .5rem;
        }
        .btn-post:hover { transform: translateY(-1px); box-shadow: 0 5px 16px rgba(74,102,71,.4); }
        .btn-post:active { transform: translateY(0); }

        /* Alert */
        .alert { padding: .7rem 1rem; border-radius: 10px; font-size: .82rem; margin-bottom: 1rem; display: flex; align-items: center; gap: .5rem; }
        .alert-success { background: rgba(139,168,136,.15); border: 1px solid rgba(139,168,136,.4); color: var(--sage-dk); }
        .alert-error { background: rgba(212,165,160,.2); border: 1px solid rgba(212,165,160,.5); color: #8B3A35; }

        /* Messages list */
        .messages-header {
            display: flex; align-items: center; justify-content: space-between;
            margin-bottom: 1rem;
        }
        .badge {
            background: var(--sage-lt); color: var(--sage-dk);
            font-size: .72rem; font-weight: 500; padding: .25rem .6rem;
            border-radius: 20px;
        }

        .message-card {
            background: rgba(253,250,246,.88);
            border: 1px solid rgba(197,213,194,.4);
            border-radius: 16px; padding: 1.25rem 1.5rem;
            margin-bottom: .9rem;
            box-shadow: 0 1px 8px var(--shadow);
            animation: fadeUp .4s ease both;
        }
        @keyframes fadeUp { from{opacity:0;transform:translateY(10px)} to{opacity:1;transform:translateY(0)} }
        .msg-header { display: flex; align-items: center; gap: .6rem; margin-bottom: .6rem; }
        .msg-avatar {
            width: 34px; height: 34px; border-radius: 50%;
            background: linear-gradient(135deg, var(--blush), var(--blush-lt));
            display: flex; align-items: center; justify-content: center;
            font-size: .78rem; font-weight: 600; color: #8B3A35; text-transform: uppercase;
            flex-shrink: 0;
        }
        .msg-meta { flex: 1; }
        .msg-name { font-size: .88rem; font-weight: 500; color: var(--charcoal); }
        .msg-time { font-size: .73rem; color: #B5AFA9; }
        .msg-body { font-size: .88rem; color: #4A4845; line-height: 1.6; }

        .empty-state {
            text-align: center; padding: 3rem 1rem;
            color: var(--muted);
        }
        .empty-state svg { opacity: .3; margin-bottom: 1rem; }
        .empty-state p { font-family: 'Cormorant Garamond', serif; font-style: italic; font-size: 1.1rem; }

        /* Footer */
        .footer { text-align: center; padding: 2rem; font-family: 'Cormorant Garamond', serif; font-style: italic; font-size: .82rem; color: #C5BFB9; }
    </style>
</head>
<body>
    <div class="orb o1"></div>
    <div class="orb o2"></div>

    <!-- Navbar -->
    <nav class="navbar">
        <a class="nav-brand" href="#">
            <div class="icon">
                <svg viewBox="0 0 24 24"><path d="M17 8C8 10 5.9 16.17 3.82 21.34L5.71 22l1-2.3A4.49 4.49 0 0 0 8 20C19 20 22 3 22 3c-1 2-8 2-8 2"/></svg>
            </div>
            GuestBook
        </a>
        <div class="nav-right">
            <div class="nav-user">
                <div class="avatar"><%= loggedInUser.getFullName() != null ? loggedInUser.getFullName().substring(0,1) : loggedInUser.getUsername().substring(0,1) %></div>
                <span><%= loggedInUser.getFullName() != null ? loggedInUser.getFullName() : loggedInUser.getUsername() %></span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="btn-logout">Keluar</a>
        </div>
    </nav>

    <main class="main">

        <!-- Welcome banner -->
        <div class="welcome-card">
            <div class="welcome-label">Selamat datang kembali</div>
            <div class="welcome-name">Halo, <em><%= loggedInUser.getFullName() != null ? loggedInUser.getFullName() : loggedInUser.getUsername() %></em> ✦</div>
            <div class="welcome-sub">Bagikan sesuatu yang indah hari ini</div>
        </div>

        <!-- Post message -->
        <div class="form-card">
            <h2 class="section-title">Tinggalkan <em>pesan</em></h2>

            <% if (request.getAttribute("successMessage") != null) { %>
            <div class="alert alert-success">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="20 6 9 17 4 12"/></svg>
                <%= request.getAttribute("successMessage") %>
            </div>
            <% } %>
            <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-error">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
                <%= request.getAttribute("errorMessage") %>
            </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/guestbook" method="post">
                <div class="form-group">
                    <label class="form-label" for="message">Pesan kamu</label>
                    <textarea class="form-textarea" id="message" name="message"
                        placeholder="Tulis sesuatu yang berarti..." maxlength="500"
                        oninput="document.getElementById('cc').textContent = this.value.length + '/500'"></textarea>
                    <div class="char-count"><span id="cc">0/500</span></div>
                </div>
                <button type="submit" class="btn-post">
                    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <line x1="22" y1="2" x2="11" y2="13"/><polygon points="22 2 15 22 11 13 2 9 22 2"/>
                    </svg>
                    Kirim Pesan
                </button>
            </form>
        </div>

        <!-- Messages list -->
        <div class="messages-header">
            <h2 class="section-title" style="margin-bottom:0">Pesan <em>terbaru</em></h2>
            <span class="badge" id="msgCount">memuat...</span>
        </div>

        <div id="messageList">
            <%
                java.util.List<com.guestbook.model.GuestMessage> messages =
                    (java.util.List<com.guestbook.model.GuestMessage>) request.getAttribute("messages");
                if (messages == null || messages.isEmpty()) {
            %>
            <div class="empty-state">
                <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.2">
                    <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>
                </svg>
                <p>Belum ada pesan. Jadilah yang pertama!</p>
            </div>
            <%
                } else {
                    request.setAttribute("_count", messages.size());
            %>
            <script>document.getElementById('msgCount').textContent = '<%= messages.size() %> pesan';</script>
            <%
                    for (com.guestbook.model.GuestMessage msg : messages) {
                        String initial = msg.getFullName() != null && !msg.getFullName().isEmpty()
                            ? msg.getFullName().substring(0,1).toUpperCase()
                            : msg.getUsername().substring(0,1).toUpperCase();
            %>
            <div class="message-card">
                <div class="msg-header">
                    <div class="msg-avatar"><%= initial %></div>
                    <div class="msg-meta">
                        <div class="msg-name"><%= msg.getFullName() != null ? msg.getFullName() : msg.getUsername() %></div>
                        <div class="msg-time"><%= msg.getCreatedAt() %></div>
                    </div>
                </div>
                <div class="msg-body"><%= msg.getMessage() %></div>
            </div>
            <%
                    }
                }
            %>
        </div>

        <% if (request.getAttribute("_count") == null) { %>
        <script>document.getElementById('msgCount').textContent = '0 pesan';</script>
        <% } %>

    </main>

    <div class="footer">"Every visit leaves a trace of beauty."</div>
</body>
</html>
