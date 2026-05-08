<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;600;700;800&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 28px;
            font-family: 'Manrope', sans-serif;
            color: #10223a;
            background:
                radial-gradient(circle at top left, rgba(255, 209, 102, 0.48), transparent 28%),
                radial-gradient(circle at bottom right, rgba(45, 156, 219, 0.30), transparent 32%),
                linear-gradient(135deg, #f6efe5 0%, #f3f7fb 48%, #e6eef8 100%);
        }

        .shell {
            width: 100%;
            max-width: 1080px;
            display: grid;
            grid-template-columns: 1.05fr 0.95fr;
            background: rgba(255, 255, 255, 0.82);
            backdrop-filter: blur(18px);
            border: 1px solid rgba(255, 255, 255, 0.65);
            border-radius: 32px;
            overflow: hidden;
            box-shadow: 0 28px 70px rgba(20, 40, 80, 0.16);
        }

        .hero {
            padding: 56px 48px;
            background:
                linear-gradient(160deg, rgba(13, 39, 80, 0.96), rgba(28, 91, 153, 0.92)),
                linear-gradient(160deg, #163b68, #2d9cdb);
            color: #f8fbff;
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            min-height: 680px;
        }

        .hero::before,
        .hero::after {
            content: "";
            position: absolute;
            border-radius: 999px;
            opacity: 0.22;
            pointer-events: none;
        }

        .hero::before {
            width: 260px;
            height: 260px;
            right: -70px;
            top: 58px;
            background: #ffd166;
        }

        .hero::after {
            width: 180px;
            height: 180px;
            left: -40px;
            bottom: 70px;
            background: #ffffff;
        }

        .brand,
        .hero-points {
            position: relative;
            z-index: 1;
        }

        .brand-mark {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 52px;
            height: 52px;
            border-radius: 16px;
            background: rgba(255, 255, 255, 0.12);
            border: 1px solid rgba(255, 255, 255, 0.24);
            font-weight: 800;
            letter-spacing: 1px;
            margin-bottom: 18px;
        }

        .brand h1 {
            font-size: 2.8rem;
            line-height: 1.02;
            font-weight: 800;
            max-width: 420px;
            margin-bottom: 16px;
        }

        .brand p {
            max-width: 420px;
            color: rgba(244, 248, 255, 0.82);
            font-size: 1rem;
            line-height: 1.7;
        }

        .hero-points {
            display: grid;
            gap: 14px;
        }

        .point {
            padding: 16px 18px;
            border-radius: 18px;
            background: rgba(255, 255, 255, 0.12);
            border: 1px solid rgba(255, 255, 255, 0.18);
        }

        .point strong {
            display: block;
            font-size: 0.95rem;
            margin-bottom: 4px;
        }

        .point span {
            color: rgba(244, 248, 255, 0.8);
            font-size: 0.9rem;
        }

        .panel {
            padding: 48px 44px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(180deg, rgba(255,255,255,0.86), rgba(244,248,252,0.96));
        }

        .login-container {
            width: 100%;
            max-width: 390px;
        }

        .eyebrow {
            display: inline-block;
            padding: 8px 14px;
            border-radius: 999px;
            background: #eef4ff;
            color: #245d9c;
            font-size: 0.76rem;
            font-weight: 700;
            letter-spacing: 0.08em;
            text-transform: uppercase;
            margin-bottom: 16px;
        }

        .login-container h2 {
            font-size: 2.1rem;
            line-height: 1.1;
            margin-bottom: 10px;
            font-weight: 800;
            color: #10223a;
        }

        .intro {
            color: #5c6b7b;
            line-height: 1.7;
            margin-bottom: 28px;
            font-size: 0.95rem;
        }

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-size: 0.8rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            color: #4d5e70;
        }

        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 15px 16px;
            border-radius: 18px;
            border: 1px solid #d7e1eb;
            background: rgba(255, 255, 255, 0.96);
            font-size: 0.98rem;
            font-family: inherit;
            color: #10223a;
            transition: border-color 0.2s ease, box-shadow 0.2s ease, transform 0.2s ease;
        }

        input[type="email"]:focus,
        input[type="password"]:focus {
            outline: none;
            border-color: #2d9cdb;
            box-shadow: 0 0 0 4px rgba(45, 156, 219, 0.14);
            transform: translateY(-1px);
        }

        .btn {
            width: 100%;
            padding: 15px 18px;
            border: none;
            border-radius: 18px;
            font-size: 0.98rem;
            font-weight: 800;
            font-family: inherit;
            cursor: pointer;
            transition: transform 0.2s ease, box-shadow 0.2s ease, opacity 0.2s ease;
        }

        .btn:hover {
            transform: translateY(-2px);
        }

        .btn-primary {
            background: linear-gradient(135deg, #153f70, #2d9cdb);
            color: #ffffff;
            box-shadow: 0 18px 30px rgba(34, 94, 158, 0.25);
            margin: 8px 0 12px;
        }

        .btn-secondary {
            background: #ffffff;
            color: #153f70;
            border: 1px solid #d7e1eb;
        }

        .btn-secondary:hover {
            box-shadow: 0 12px 26px rgba(16, 34, 58, 0.08);
        }

        .error-overlay,
        .success-overlay {
            position: fixed;
            inset: 0;
            background: rgba(10, 18, 30, 0.55);
            backdrop-filter: blur(8px);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 24px;
            z-index: 1000;
        }

        .error-card,
        .success-card {
            width: 100%;
            max-width: 420px;
            background: #ffffff;
            border-radius: 28px;
            padding: 34px 30px;
            text-align: center;
            box-shadow: 0 30px 60px rgba(10, 18, 30, 0.24);
        }

        .error-card { border-top: 6px solid #d94c3d; }
        .success-card { border-top: 6px solid #2e9d64; }

        .error-icon,
        .success-icon {
            width: 78px;
            height: 78px;
            border-radius: 24px;
            margin: 0 auto 18px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            font-weight: 800;
        }

        .error-icon {
            background: #fdecea;
            color: #d94c3d;
        }

        .success-icon {
            background: #eaf8f1;
            color: #2e9d64;
        }

        .error-title,
        .success-title {
            font-size: 1.55rem;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .error-title { color: #c0392b; }
        .success-title { color: #248a55; }

        .error-body,
        .success-body {
            color: #5c6b7b;
            line-height: 1.7;
            margin-bottom: 22px;
        }

        .countdown-timer {
            background: #f5f8fb;
            border-radius: 22px;
            padding: 16px;
        }

        .timer-text {
            font-size: 0.82rem;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            color: #6b7d90;
            margin-bottom: 8px;
        }

        .timer-number {
            font-size: 2rem;
            font-weight: 800;
            color: #153f70;
        }

        .timer-unit {
            font-size: 0.9rem;
            color: #728399;
            margin-left: 4px;
        }

        .progress-bar {
            width: 100%;
            height: 6px;
            border-radius: 999px;
            overflow: hidden;
            background: #dde7f1;
            margin-top: 14px;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #153f70, #2d9cdb);
            animation: shrink 5s linear forwards;
        }

        .manual-link {
            margin-top: 14px;
            font-size: 0.86rem;
        }

        .manual-link a {
            color: #245d9c;
            text-decoration: none;
            font-weight: 700;
        }

        .manual-link a:hover {
            text-decoration: underline;
        }

        input:disabled,
        button:disabled {
            opacity: 0.65;
            cursor: not-allowed;
        }

        @keyframes shrink {
            from { width: 100%; }
            to { width: 0; }
        }

        @media (max-width: 920px) {
            .shell {
                grid-template-columns: 1fr;
            }

            .hero {
                min-height: auto;
                padding: 42px 32px;
                gap: 30px;
            }

            .panel {
                padding: 38px 28px;
            }
        }

        @media (max-width: 560px) {
            body {
                padding: 14px;
            }

            .hero,
            .panel {
                padding: 28px 22px;
            }

            .brand h1,
            .login-container h2 {
                font-size: 1.8rem;
            }
        }
    </style>
</head>
<body>

<%
    String errorMessage = (String) request.getAttribute("errorMessage");
    String successMessage = (String) request.getAttribute("successMessage");
    boolean showError = errorMessage instanceof String;
    boolean showSuccess = successMessage instanceof String;
%>

<div class="shell">
    <div class="hero">
        <div class="brand">
            <div class="brand-mark">CM</div>
            <h1>Club spaces that feel organized from the first login.</h1>
            <p>Manage clubs, events, members, and communication in one place with a dashboard built for admins, managers, and students.</p>
        </div>
        <div class="hero-points">
            <div class="point">
                <strong>Clear roles</strong>
                <span>Separate spaces for administration, club managers, and students.</span>
            </div>
            <div class="point">
                <strong>Simple communication</strong>
                <span>Messages and event information stay tied to each club.</span>
            </div>
            <div class="point">
                <strong>Fast onboarding</strong>
                <span>Create an account in a moment and jump straight into your club area.</span>
            </div>
        </div>
    </div>

    <div class="panel">
        <form class="login-container" action="<%= request.getContextPath() %>/LoginServlet" method="post" id="loginForm">
            <span class="eyebrow">Club Manager</span>
            <h2>Sign in</h2>
            <p class="intro">Enter your account details to continue to your dashboard.</p>

            <div class="form-group">
                <label for="email">Email address</label>
                <input type="email" id="email" name="email" placeholder="you@example.com" required <%= (showError || showSuccess) ? "disabled" : "" %>>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input type="password" id="password" name="password" placeholder="Enter your password" required <%= (showError || showSuccess) ? "disabled" : "" %>>
            </div>

            <button type="submit" class="btn btn-primary" <%= (showError || showSuccess) ? "disabled" : "" %>>Login</button>
            <button type="button" class="btn btn-secondary" onclick="window.location.href='<%= request.getContextPath() %>/SignUpServlet'" <%= (showError || showSuccess) ? "disabled" : "" %>>Create Account</button>
        </form>
    </div>
</div>

<% if (showError) { %>
    <div class="error-overlay" id="messageOverlay">
        <div class="error-card">
            <div class="error-icon">!</div>
            <div class="error-title">Login failed</div>
            <div class="error-body">
                <%= errorMessage %><br>
                Please check your credentials and try again.
            </div>
            <div class="countdown-timer">
                <div class="timer-text">Redirecting in</div>
                <div>
                    <span class="timer-number" id="countdown">5</span>
                    <span class="timer-unit">seconds</span>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill" id="progressFill"></div>
                </div>
            </div>
            <div class="manual-link">
                <a href="<%= request.getContextPath() %>/views/Login.jsp">Return to login</a>
            </div>
        </div>
    </div>

    <script>
        var seconds = 5;
        var countdownElement = document.getElementById('countdown');
        var form = document.getElementById('loginForm');
        var inputs = form.querySelectorAll('input, button');
        inputs.forEach(function(input) {
            input.disabled = true;
        });

        var timer = setInterval(function() {
            seconds--;
            countdownElement.textContent = seconds;
            if (seconds <= 0) {
                clearInterval(timer);
                window.location.href = '<%= request.getContextPath() %>/views/Login.jsp';
            }
        }, 1000);
    </script>
<% } %>

<% if (showSuccess) { %>
    <div class="success-overlay" id="messageOverlay">
        <div class="success-card">
            <div class="success-icon">OK</div>
            <div class="success-title">Success</div>
            <div class="success-body">
                <%= successMessage %><br>
                You can now login to your account.
            </div>
            <div class="countdown-timer">
                <div class="timer-text">Redirecting in</div>
                <div>
                    <span class="timer-number" id="countdown">5</span>
                    <span class="timer-unit">seconds</span>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill" id="progressFill"></div>
                </div>
            </div>
            <div class="manual-link">
                <a href="<%= request.getContextPath() %>/views/Login.jsp">Return to login</a>
            </div>
        </div>
    </div>

    <script>
        var seconds = 5;
        var countdownElement = document.getElementById('countdown');
        var form = document.getElementById('loginForm');
        var inputs = form.querySelectorAll('input, button');
        inputs.forEach(function(input) {
            input.disabled = true;
        });

        var timer = setInterval(function() {
            seconds--;
            countdownElement.textContent = seconds;
            if (seconds <= 0) {
                clearInterval(timer);
                window.location.href = '<%= request.getContextPath() %>/views/Login.jsp';
            }
        }, 1000);
    </script>
<% } %>

</body>
</html>
