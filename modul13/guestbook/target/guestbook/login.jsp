<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guest Book — Sign In</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,300;0,400;0,600;1,300;1,400&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        *, *::before, *::after {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        :root {
            --sage:     #8BA888;
            --sage-lt:  #C5D5C2;
            --sage-dk:  #4A6647;
            --blush:    #D4A5A0;
            --blush-lt: #EDD5D2;
            --cream:    #F7F3EE;
            --warm-wh:  #FDFAF6;
            --charcoal: #2C2C2A;
            --muted:    #7A7570;
            --border:   rgba(139,168,136,0.25);
            --shadow:   rgba(74,102,71,0.12);
        }

        html, body {
            height: 100%;
        }

        body {
            font-family: 'DM Sans', sans-serif;
            background-color: var(--cream);
            display: flex;
            align-items: center;
            justify-content: center;
            min-height: 100vh;
            overflow: hidden;
            position: relative;
        }

        /* Decorative botanical background */
        .bg-layer {
            position: fixed;
            inset: 0;
            pointer-events: none;
            z-index: 0;
        }

        .bg-layer svg {
            width: 100%;
            height: 100%;
        }

        /* Floating orbs */
        .orb {
            position: fixed;
            border-radius: 50%;
            filter: blur(80px);
            opacity: 0.35;
            pointer-events: none;
            z-index: 0;
        }

        .orb-1 {
            width: 500px; height: 500px;
            background: var(--sage-lt);
            top: -100px; left: -100px;
            animation: drift1 18s ease-in-out infinite alternate;
        }

        .orb-2 {
            width: 400px; height: 400px;
            background: var(--blush-lt);
            bottom: -80px; right: -80px;
            animation: drift2 22s ease-in-out infinite alternate;
        }

        .orb-3 {
            width: 300px; height: 300px;
            background: #E8D5B8;
            top: 50%; left: 60%;
            animation: drift3 15s ease-in-out infinite alternate;
        }

        @keyframes drift1 {
            from { transform: translate(0, 0) scale(1); }
            to   { transform: translate(40px, 60px) scale(1.1); }
        }
        @keyframes drift2 {
            from { transform: translate(0, 0) scale(1); }
            to   { transform: translate(-50px, -40px) scale(1.08); }
        }
        @keyframes drift3 {
            from { transform: translate(0, 0) scale(1); }
            to   { transform: translate(30px, -50px) scale(0.95); }
        }

        /* Main card */
        .card-wrapper {
            position: relative;
            z-index: 1;
            width: 100%;
            max-width: 440px;
            padding: 1.5rem;
            animation: fadeUp 0.8s cubic-bezier(0.16, 1, 0.3, 1) both;
        }

        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(28px); }
            to   { opacity: 1; transform: translateY(0); }
        }

        .card {
            background: rgba(253, 250, 246, 0.85);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 1px solid rgba(197, 213, 194, 0.5);
            border-radius: 24px;
            padding: 2.75rem 2.5rem;
            box-shadow:
                0 4px 24px var(--shadow),
                0 1px 0 rgba(255,255,255,0.8) inset;
        }

        /* Header */
        .card-header {
            text-align: center;
            margin-bottom: 2rem;
        }

        .leaf-icon {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 56px;
            height: 56px;
            background: linear-gradient(135deg, var(--sage-lt), var(--sage));
            border-radius: 16px;
            margin-bottom: 1.25rem;
            box-shadow: 0 4px 12px rgba(139,168,136,0.35);
        }

        .leaf-icon svg {
            width: 28px;
            height: 28px;
            fill: white;
        }

        .card-title {
            font-family: 'Cormorant Garamond', serif;
            font-size: 2rem;
            font-weight: 400;
            color: var(--charcoal);
            letter-spacing: -0.01em;
            line-height: 1.2;
        }

        .card-title em {
            font-style: italic;
            color: var(--sage-dk);
        }

        .card-subtitle {
            font-size: 0.875rem;
            color: var(--muted);
            margin-top: 0.4rem;
            font-weight: 300;
            letter-spacing: 0.02em;
        }

        /* Alert messages */
        .alert {
            padding: 0.75rem 1rem;
            border-radius: 10px;
            font-size: 0.82rem;
            margin-bottom: 1.25rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .alert-error {
            background: rgba(212,165,160,0.2);
            border: 1px solid rgba(212,165,160,0.5);
            color: #8B3A35;
        }

        .alert-success {
            background: rgba(139,168,136,0.15);
            border: 1px solid rgba(139,168,136,0.4);
            color: var(--sage-dk);
        }

        /* Form */
        .form-group {
            margin-bottom: 1.1rem;
        }

        .form-label {
            display: block;
            font-size: 0.78rem;
            font-weight: 500;
            color: var(--muted);
            letter-spacing: 0.06em;
            text-transform: uppercase;
            margin-bottom: 0.45rem;
        }

        .input-wrap {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            width: 16px;
            height: 16px;
            color: var(--sage);
            pointer-events: none;
        }

        .form-input {
            width: 100%;
            padding: 0.75rem 1rem 0.75rem 2.75rem;
            border: 1.5px solid var(--border);
            border-radius: 12px;
            background: rgba(255,255,255,0.7);
            font-family: 'DM Sans', sans-serif;
            font-size: 0.93rem;
            color: var(--charcoal);
            transition: all 0.2s ease;
            outline: none;
        }

        .form-input::placeholder {
            color: #B5AFA9;
        }

        .form-input:focus {
            border-color: var(--sage);
            background: rgba(255,255,255,0.95);
            box-shadow: 0 0 0 3.5px rgba(139,168,136,0.15);
        }

        .password-toggle {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            cursor: pointer;
            color: var(--muted);
            padding: 4px;
            line-height: 1;
            transition: color 0.2s;
        }

        .password-toggle:hover { color: var(--sage-dk); }

        /* Remember & forgot */
        .form-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 1.5rem;
            margin-top: 0.25rem;
        }

        .checkbox-wrap {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            cursor: pointer;
        }

        .checkbox-wrap input[type="checkbox"] {
            appearance: none;
            width: 16px;
            height: 16px;
            border: 1.5px solid var(--sage-lt);
            border-radius: 5px;
            background: white;
            cursor: pointer;
            position: relative;
            transition: all 0.2s;
        }

        .checkbox-wrap input[type="checkbox"]:checked {
            background: var(--sage);
            border-color: var(--sage);
        }

        .checkbox-wrap input[type="checkbox"]:checked::after {
            content: '';
            position: absolute;
            left: 4px;
            top: 1.5px;
            width: 5px;
            height: 9px;
            border: 2px solid white;
            border-top: none;
            border-left: none;
            transform: rotate(45deg);
        }

        .checkbox-label {
            font-size: 0.82rem;
            color: var(--muted);
        }

        .forgot-link {
            font-size: 0.82rem;
            color: var(--sage-dk);
            text-decoration: none;
            transition: opacity 0.2s;
        }

        .forgot-link:hover { opacity: 0.7; }

        /* Submit button */
        .btn-submit {
            width: 100%;
            padding: 0.85rem;
            background: linear-gradient(135deg, var(--sage-dk) 0%, var(--sage) 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-family: 'DM Sans', sans-serif;
            font-size: 0.93rem;
            font-weight: 500;
            letter-spacing: 0.02em;
            cursor: pointer;
            transition: all 0.25s ease;
            box-shadow: 0 4px 14px rgba(74,102,71,0.35);
            position: relative;
            overflow: hidden;
        }

        .btn-submit::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, rgba(255,255,255,0.12) 0%, transparent 100%);
            opacity: 0;
            transition: opacity 0.2s;
        }

        .btn-submit:hover {
            transform: translateY(-1px);
            box-shadow: 0 6px 20px rgba(74,102,71,0.4);
        }

        .btn-submit:hover::before { opacity: 1; }
        .btn-submit:active { transform: translateY(0); }

        /* Divider */
        .divider {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin: 1.5rem 0;
            color: #C5BFB9;
            font-size: 0.78rem;
        }

        .divider::before, .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: var(--border);
        }

        /* Register link */
        .register-link {
            text-align: center;
            font-size: 0.85rem;
            color: var(--muted);
        }

        .register-link a {
            color: var(--sage-dk);
            text-decoration: none;
            font-weight: 500;
            transition: opacity 0.2s;
        }

        .register-link a:hover { opacity: 0.7; }

        /* Footer quote */
        .footer-quote {
            text-align: center;
            margin-top: 2rem;
            font-family: 'Cormorant Garamond', serif;
            font-style: italic;
            font-size: 0.85rem;
            color: #B5AFA9;
        }

        /* Decorative dots */
        .dots {
            position: fixed;
            pointer-events: none;
            z-index: 0;
        }

        .dots-tl { top: 2rem; left: 2rem; }
        .dots-br { bottom: 2rem; right: 2rem; }
    </style>
</head>
<body>

    <!-- Background orbs -->
    <div class="orb orb-1"></div>
    <div class="orb orb-2"></div>
    <div class="orb orb-3"></div>

    <!-- Decorative dots -->
    <svg class="dots dots-tl" width="80" height="80" viewBox="0 0 80 80" fill="none" xmlns="http://www.w3.org/2000/svg">
        <circle cx="10" cy="10" r="3" fill="#C5D5C2" opacity="0.6"/>
        <circle cx="30" cy="10" r="3" fill="#C5D5C2" opacity="0.4"/>
        <circle cx="50" cy="10" r="3" fill="#C5D5C2" opacity="0.2"/>
        <circle cx="10" cy="30" r="3" fill="#C5D5C2" opacity="0.4"/>
        <circle cx="30" cy="30" r="3" fill="#C5D5C2" opacity="0.3"/>
        <circle cx="10" cy="50" r="3" fill="#C5D5C2" opacity="0.2"/>
    </svg>

    <svg class="dots dots-br" width="80" height="80" viewBox="0 0 80 80" fill="none" xmlns="http://www.w3.org/2000/svg">
        <circle cx="70" cy="70" r="3" fill="#D4A5A0" opacity="0.6"/>
        <circle cx="50" cy="70" r="3" fill="#D4A5A0" opacity="0.4"/>
        <circle cx="30" cy="70" r="3" fill="#D4A5A0" opacity="0.2"/>
        <circle cx="70" cy="50" r="3" fill="#D4A5A0" opacity="0.4"/>
        <circle cx="50" cy="50" r="3" fill="#D4A5A0" opacity="0.3"/>
        <circle cx="70" cy="30" r="3" fill="#D4A5A0" opacity="0.2"/>
    </svg>

    <!-- Login Card -->
    <div class="card-wrapper">
        <div class="card">
            <div class="card-header">
                <div class="leaf-icon">
                    <!-- Leaf SVG -->
                    <svg viewBox="0 0 24 24" xmlns="http://www.w3.org/2000/svg">
                        <path d="M17 8C8 10 5.9 16.17 3.82 21.34L5.71 22l1-2.3A4.49 4.49 0 0 0 8 20C19 20 22 3 22 3c-1 2-8 2-8 2"/>
                    </svg>
                </div>
                <h1 class="card-title">Welcome to <em>GuestBook</em></h1>
                <p class="card-subtitle">Sign in to leave your message</p>
            </div>

            <%-- Display error message --%>
            <% if (request.getAttribute("errorMessage") != null) { %>
            <div class="alert alert-error">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>
                </svg>
                <%= request.getAttribute("errorMessage") %>
            </div>
            <% } %>

            <%-- Display success message (e.g. after registration) --%>
            <% if (request.getParameter("registered") != null) { %>
            <div class="alert alert-success">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <polyline points="20 6 9 17 4 12"/>
                </svg>
                Akun berhasil dibuat. Silakan masuk.
            </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/login" method="post">
                <div class="form-group">
                    <label class="form-label" for="username">Username</label>
                    <div class="input-wrap">
                        <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                            <circle cx="12" cy="7" r="4"/>
                        </svg>
                        <input
                            class="form-input"
                            type="text"
                            id="username"
                            name="username"
                            placeholder="your_username"
                            value="<%= request.getAttribute("username") != null ? request.getAttribute("username") : "" %>"
                            required
                            autocomplete="username"
                        />
                    </div>
                </div>

                <div class="form-group">
                    <label class="form-label" for="password">Password</label>
                    <div class="input-wrap">
                        <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"/>
                            <path d="M7 11V7a5 5 0 0 1 10 0v4"/>
                        </svg>
                        <input
                            class="form-input"
                            type="password"
                            id="password"
                            name="password"
                            placeholder="••••••••"
                            required
                            autocomplete="current-password"
                        />
                        <button type="button" class="password-toggle" id="togglePwd" aria-label="Tampilkan password">
                            <svg id="eyeIcon" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                <circle cx="12" cy="12" r="3"/>
                            </svg>
                        </button>
                    </div>
                </div>

                <div class="form-row">
                    <label class="checkbox-wrap">
                        <input type="checkbox" name="rememberMe" id="rememberMe"/>
                        <span class="checkbox-label">Ingat saya</span>
                    </label>
                    <a href="${pageContext.request.contextPath}/forgot-password" class="forgot-link">Lupa password?</a>
                </div>

                <button type="submit" class="btn-submit">Masuk ke GuestBook</button>
            </form>

            <div class="divider">atau</div>

            <p class="register-link">
                Belum punya akun? <a href="${pageContext.request.contextPath}/register">Daftar sekarang</a>
            </p>
        </div>

        <p class="footer-quote">"Every visit leaves a trace of beauty."</p>
    </div>

    <script>
        // Password toggle
        const toggleBtn = document.getElementById('togglePwd');
        const pwdInput  = document.getElementById('password');
        const eyeIcon   = document.getElementById('eyeIcon');

        const eyeOpen = `<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>`;
        const eyeOff  = `<path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"/><line x1="1" y1="1" x2="23" y2="23"/>`;

        toggleBtn.addEventListener('click', () => {
            const isHidden = pwdInput.type === 'password';
            pwdInput.type = isHidden ? 'text' : 'password';
            eyeIcon.innerHTML = isHidden ? eyeOff : eyeOpen;
        });
    </script>
</body>
</html>
