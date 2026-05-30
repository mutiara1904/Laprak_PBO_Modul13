<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guest Book — Daftar</title>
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
        html, body { height: 100%; }
        body {
            font-family: 'DM Sans', sans-serif;
            background-color: var(--cream);
            display: flex; align-items: center; justify-content: center;
            min-height: 100vh; overflow-x: hidden; position: relative;
        }
        .orb { position: fixed; border-radius: 50%; filter: blur(80px); opacity: .35; pointer-events: none; z-index: 0; }
        .orb-1 { width: 500px; height: 500px; background: var(--sage-lt); top: -100px; left: -100px; animation: drift1 18s ease-in-out infinite alternate; }
        .orb-2 { width: 400px; height: 400px; background: var(--blush-lt); bottom: -80px; right: -80px; animation: drift2 22s ease-in-out infinite alternate; }
        @keyframes drift1 { from { transform: translate(0,0); } to { transform: translate(40px,60px); } }
        @keyframes drift2 { from { transform: translate(0,0); } to { transform: translate(-50px,-40px); } }
        .card-wrapper {
            position: relative; z-index: 1;
            width: 100%; max-width: 460px; padding: 1.5rem;
            animation: fadeUp 0.8s cubic-bezier(0.16,1,0.3,1) both;
        }
        @keyframes fadeUp { from { opacity: 0; transform: translateY(28px); } to { opacity: 1; transform: translateY(0); } }
        .card {
            background: rgba(253,250,246,.85);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(197,213,194,.5);
            border-radius: 24px;
            padding: 2.5rem;
            box-shadow: 0 4px 24px var(--shadow), 0 1px 0 rgba(255,255,255,.8) inset;
        }
        .card-header { text-align: center; margin-bottom: 1.75rem; }
        .leaf-icon {
            display: inline-flex; align-items: center; justify-content: center;
            width: 50px; height: 50px;
            background: linear-gradient(135deg, var(--sage-lt), var(--sage));
            border-radius: 14px; margin-bottom: 1rem;
            box-shadow: 0 4px 12px rgba(139,168,136,.35);
        }
        .leaf-icon svg { width: 24px; height: 24px; fill: white; }
        .card-title { font-family: 'Cormorant Garamond', serif; font-size: 1.85rem; font-weight: 400; color: var(--charcoal); }
        .card-title em { font-style: italic; color: var(--sage-dk); }
        .card-subtitle { font-size: .8rem; color: var(--muted); margin-top: .3rem; font-weight: 300; }
        .alert { padding: .7rem 1rem; border-radius: 10px; font-size: .82rem; margin-bottom: 1.1rem; display: flex; align-items: center; gap: .5rem; }
        .alert-error { background: rgba(212,165,160,.2); border: 1px solid rgba(212,165,160,.5); color: #8B3A35; }
        .form-row-2 { display: grid; grid-template-columns: 1fr 1fr; gap: .75rem; }
        .form-group { margin-bottom: .9rem; }
        .form-label { display: block; font-size: .72rem; font-weight: 500; color: var(--muted); letter-spacing: .06em; text-transform: uppercase; margin-bottom: .4rem; }
        .input-wrap { position: relative; }
        .input-icon { position: absolute; left: 12px; top: 50%; transform: translateY(-50%); width: 15px; height: 15px; color: var(--sage); pointer-events: none; }
        .form-input {
            width: 100%; padding: .7rem 1rem .7rem 2.5rem;
            border: 1.5px solid var(--border); border-radius: 11px;
            background: rgba(255,255,255,.7);
            font-family: 'DM Sans', sans-serif; font-size: .88rem; color: var(--charcoal);
            transition: all .2s; outline: none;
        }
        .form-input::placeholder { color: #B5AFA9; }
        .form-input:focus { border-color: var(--sage); background: rgba(255,255,255,.95); box-shadow: 0 0 0 3.5px rgba(139,168,136,.15); }
        .password-toggle { position: absolute; right: 10px; top: 50%; transform: translateY(-50%); background: none; border: none; cursor: pointer; color: var(--muted); padding: 4px; transition: color .2s; }
        .password-toggle:hover { color: var(--sage-dk); }
        .hint { font-size: .72rem; color: #B5AFA9; margin-top: .3rem; }
        .btn-submit {
            width: 100%; padding: .82rem; margin-top: .5rem;
            background: linear-gradient(135deg, var(--sage-dk), var(--sage));
            color: white; border: none; border-radius: 11px;
            font-family: 'DM Sans', sans-serif; font-size: .9rem; font-weight: 500;
            cursor: pointer; transition: all .25s;
            box-shadow: 0 4px 14px rgba(74,102,71,.35);
        }
        .btn-submit:hover { transform: translateY(-1px); box-shadow: 0 6px 20px rgba(74,102,71,.4); }
        .btn-submit:active { transform: translateY(0); }
        .divider { display: flex; align-items: center; gap: .75rem; margin: 1.25rem 0; color: #C5BFB9; font-size: .78rem; }
        .divider::before, .divider::after { content: ''; flex: 1; height: 1px; background: var(--border); }
        .login-link { text-align: center; font-size: .82rem; color: var(--muted); }
        .login-link a { color: var(--sage-dk); text-decoration: none; font-weight: 500; }
        .footer-quote { text-align: center; margin-top: 1.5rem; font-family: 'Cormorant Garamond', serif; font-style: italic; font-size: .82rem; color: #B5AFA9; }
        .dots { position: fixed; pointer-events: none; z-index: 0; }
    </style>
</head>
<body>
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>
    <svg class="dots" style="top:1.5rem;left:1.5rem" width="64" height="64" viewBox="0 0 64 64">
        <circle cx="8" cy="8" r="2.5" fill="#C5D5C2" opacity=".6"/>
        <circle cx="24" cy="8" r="2.5" fill="#C5D5C2" opacity=".4"/>
        <circle cx="8" cy="24" r="2.5" fill="#C5D5C2" opacity=".3"/>
    </svg>
    <svg class="dots" style="bottom:1.5rem;right:1.5rem" width="64" height="64" viewBox="0 0 64 64">
        <circle cx="56" cy="56" r="2.5" fill="#D4A5A0" opacity=".6"/>
        <circle cx="40" cy="56" r="2.5" fill="#D4A5A0" opacity=".4"/>
        <circle cx="56" cy="40" r="2.5" fill="#D4A5A0" opacity=".3"/>
    </svg>

    <div class="card-wrapper">
        <div class="card">
            <div class="card-header">
                <div class="leaf-icon">
                    <svg viewBox="0 0 24 24"><path d="M17 8C8 10 5.9 16.17 3.82 21.34L5.71 22l1-2.3A4.49 4.49 0 0 0 8 20C19 20 22 3 22 3c-1 2-8 2-8 2"/></svg>
                </div>
                <h1 class="card-title">Bergabung di <em>GuestBook</em></h1>
                <p class="card-subtitle">Buat akun untuk mulai menulis pesan</p>
            </div>

            <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-error">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>
                </svg>
                <%= request.getAttribute("errorMessage") %>
            </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/register" method="post">
                <div class="form-row-2">
                    <div class="form-group">
                        <label class="form-label" for="fullName">Nama Lengkap</label>
                        <div class="input-wrap">
                            <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/>
                            </svg>
                            <input class="form-input" type="text" id="fullName" name="fullName"
                                placeholder="Nama kamu"
                                value="<%= request.getAttribute("fullName") != null ? request.getAttribute("fullName") : "" %>"
                                required/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label class="form-label" for="username">Username</label>
                        <div class="input-wrap">
                            <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                <circle cx="12" cy="8" r="4"/><path d="M4 20c0-4 3.6-7 8-7s8 3 8 7"/>
                            </svg>
                            <input class="form-input" type="text" id="username" name="username"
                                placeholder="username_unik"
                                value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>"
                                required/>
                        </div>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label" for="email">Email</label>
                    <div class="input-wrap">
                        <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                            <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/><polyline points="22,6 12,13 2,6"/>
                        </svg>
                        <input class="form-input" type="email" id="email" name="email"
                            placeholder="kamu@email.com"
                            value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>"
                            required/>
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label" for="password">Password</label>
                    <div class="input-wrap">
                        <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                            <rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                        </svg>
                        <input class="form-input" type="password" id="password" name="password"
                            placeholder="Min. 6 karakter" required/>
                        <button type="button" class="password-toggle" onclick="togglePwd('password', this)">
                            <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>
                            </svg>
                        </button>
                    </div>
                    <p class="hint">Minimal 6 karakter</p>
                </div>

                <div class="form-group">
                    <label class="form-label" for="confirmPassword">Konfirmasi Password</label>
                    <div class="input-wrap">
                        <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                            <rect x="3" y="11" width="18" height="11" rx="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                        </svg>
                        <input class="form-input" type="password" id="confirmPassword" name="confirmPassword"
                            placeholder="Ulangi password" required/>
                    </div>
                </div>

                <button type="submit" class="btn-submit">Buat Akun</button>
            </form>

            <div class="divider">sudah punya akun?</div>
            <p class="login-link"><a href="${pageContext.request.contextPath}/login">Masuk di sini</a></p>
        </div>
        <p class="footer-quote">"Every visit leaves a trace of beauty."</p>
    </div>

    <script>
        function togglePwd(id, btn) {
            const input = document.getElementById(id);
            input.type = input.type === 'password' ? 'text' : 'password';
        }
    </script>
</body>
</html>
