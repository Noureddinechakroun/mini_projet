<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.List"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;600;700;800&display=swap');

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            padding: 28px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Manrope', sans-serif;
            color: #11263d;
            background:
                radial-gradient(circle at top right, rgba(255, 183, 77, 0.44), transparent 24%),
                radial-gradient(circle at bottom left, rgba(59, 130, 246, 0.24), transparent 28%),
                linear-gradient(145deg, #fcf6ed 0%, #eef4fb 45%, #e7eef7 100%);
        }

        .shell {
            width: 100%;
            max-width: 1140px;
            display: grid;
            grid-template-columns: 0.96fr 1.04fr;
            background: rgba(255,255,255,0.84);
            backdrop-filter: blur(18px);
            border-radius: 34px;
            overflow: hidden;
            border: 1px solid rgba(255,255,255,0.7);
            box-shadow: 0 28px 80px rgba(20, 40, 80, 0.16);
        }

        .hero {
            padding: 54px 44px;
            background:
                linear-gradient(150deg, rgba(16, 41, 70, 0.96), rgba(40, 118, 171, 0.93)),
                linear-gradient(150deg, #14375e, #3193c7);
            color: #f7fbff;
            min-height: 760px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            position: relative;
        }

        .hero::before,
        .hero::after {
            content: "";
            position: absolute;
            border-radius: 999px;
            opacity: 0.2;
            pointer-events: none;
        }

        .hero::before {
            width: 240px;
            height: 240px;
            background: #ffffff;
            right: -70px;
            top: 70px;
        }

        .hero::after {
            width: 180px;
            height: 180px;
            background: #ffcc70;
            left: -55px;
            bottom: 64px;
        }

        .hero-copy,
        .hero-list {
            position: relative;
            z-index: 1;
        }

        .brand-chip {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 10px 14px;
            border-radius: 999px;
            background: rgba(255,255,255,0.12);
            border: 1px solid rgba(255,255,255,0.18);
            font-size: 0.78rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            margin-bottom: 22px;
        }

        .hero h1 {
            font-size: 2.7rem;
            line-height: 1.04;
            font-weight: 800;
            max-width: 430px;
            margin-bottom: 16px;
        }

        .hero p {
            max-width: 430px;
            color: rgba(244, 248, 255, 0.82);
            line-height: 1.75;
        }

        .hero-list {
            display: grid;
            gap: 14px;
        }

        .hero-item {
            padding: 18px;
            border-radius: 20px;
            background: rgba(255,255,255,0.12);
            border: 1px solid rgba(255,255,255,0.18);
        }

        .hero-item strong {
            display: block;
            margin-bottom: 6px;
            font-size: 0.95rem;
        }

        .hero-item span {
            color: rgba(244,248,255,0.8);
            font-size: 0.9rem;
        }

        .panel {
            padding: 44px 38px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(180deg, rgba(255,255,255,0.88), rgba(244,248,252,0.98));
        }

        .signup-container {
            width: 100%;
            max-width: 470px;
        }

        .eyebrow {
            display: inline-block;
            padding: 8px 14px;
            border-radius: 999px;
            background: #eef4ff;
            color: #265f9d;
            font-size: 0.76rem;
            font-weight: 700;
            letter-spacing: 0.08em;
            text-transform: uppercase;
            margin-bottom: 14px;
        }

        .signup-container h2 {
            font-size: 2rem;
            font-weight: 800;
            line-height: 1.1;
            margin-bottom: 10px;
            color: #11263d;
        }

        .intro {
            color: #5a6a7c;
            line-height: 1.7;
            font-size: 0.95rem;
            margin-bottom: 26px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .form-group {
            margin-bottom: 16px;
        }

        .form-group.full {
            grid-column: 1 / -1;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-size: 0.78rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.08em;
            color: #516274;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        select {
            width: 100%;
            padding: 15px 16px;
            border-radius: 18px;
            border: 1px solid #d6e0ea;
            background: rgba(255,255,255,0.97);
            color: #11263d;
            font-size: 0.97rem;
            font-family: inherit;
            transition: border-color 0.2s ease, box-shadow 0.2s ease, transform 0.2s ease;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="password"]:focus,
        select:focus {
            outline: none;
            border-color: #2f95cb;
            box-shadow: 0 0 0 4px rgba(47, 149, 203, 0.14);
            transform: translateY(-1px);
        }

        .role-picker {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
        }

        .radio-option {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 14px 16px;
            border-radius: 18px;
            border: 1px solid #d6e0ea;
            background: rgba(255,255,255,0.96);
            cursor: pointer;
            transition: border-color 0.2s ease, transform 0.2s ease, box-shadow 0.2s ease;
        }

        .radio-option:hover {
            transform: translateY(-1px);
            border-color: #aac5da;
            box-shadow: 0 12px 24px rgba(17, 38, 61, 0.06);
        }

        .radio-option input[type="radio"] {
            accent-color: #245d9c;
            width: 18px;
            height: 18px;
            cursor: pointer;
        }

        .radio-copy strong {
            display: block;
            font-size: 0.92rem;
            color: #11263d;
            margin-bottom: 3px;
        }

        .radio-copy span {
            color: #66778a;
            font-size: 0.82rem;
        }

        .btn {
            width: 100%;
            padding: 15px 18px;
            border-radius: 18px;
            border: none;
            font-size: 0.97rem;
            font-weight: 800;
            font-family: inherit;
            cursor: pointer;
            transition: transform 0.2s ease, box-shadow 0.2s ease, opacity 0.2s ease;
        }

        .btn:hover {
            transform: translateY(-2px);
        }

        .btn-primary {
            margin-top: 8px;
            background: linear-gradient(135deg, #153f70, #2f95cb);
            color: #ffffff;
            box-shadow: 0 18px 30px rgba(34, 94, 158, 0.24);
        }

        .btn-secondary {
            margin-top: 12px;
            background: #ffffff;
            color: #153f70;
            border: 1px solid #d6e0ea;
        }

        .message-overlay {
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

        .message-card {
            width: 100%;
            max-width: 420px;
            background: #ffffff;
            border-radius: 28px;
            padding: 34px 30px;
            text-align: center;
            box-shadow: 0 30px 60px rgba(10, 18, 30, 0.24);
        }

        .success-card { border-top: 6px solid #2e9d64; }
        .error-card { border-top: 6px solid #d94c3d; }

        .message-icon {
            width: 78px;
            height: 78px;
            margin: 0 auto 18px;
            border-radius: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            font-weight: 800;
        }

        .success-icon {
            background: #eaf8f1;
            color: #2e9d64;
        }

        .error-icon {
            background: #fdecea;
            color: #d94c3d;
        }

        .message-title {
            font-size: 1.55rem;
            font-weight: 800;
            margin-bottom: 10px;
        }

        .success-title { color: #248a55; }
        .error-title { color: #c0392b; }

        .message-body {
            color: #5a6a7c;
            line-height: 1.7;
            margin-bottom: 22px;
        }

        .countdown-timer {
            background: #f5f8fb;
            border-radius: 22px;
            padding: 16px;
            margin-top: 8px;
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
            background: linear-gradient(90deg, #153f70, #2f95cb);
            animation: shrink 10s linear forwards;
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
        select:disabled,
        button:disabled {
            opacity: 0.65;
            cursor: not-allowed;
        }

        @keyframes shrink {
            from { width: 100%; }
            to { width: 0; }
        }

        @media (max-width: 960px) {
            .shell {
                grid-template-columns: 1fr;
            }

            .hero {
                min-height: auto;
                padding: 40px 30px;
                gap: 32px;
            }

            .panel {
                padding: 34px 24px;
            }
        }

        @media (max-width: 620px) {
            body {
                padding: 14px;
            }

            .hero,
            .panel {
                padding: 26px 20px;
            }

            .form-grid,
            .role-picker {
                grid-template-columns: 1fr;
            }

            .hero h1,
            .signup-container h2 {
                font-size: 1.8rem;
            }
        }
    </style>
</head>
<body>

<%
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
    List<String> clubs = (List<String>) request.getAttribute("clubs");
    boolean showSuccess = successMessage instanceof String;
    boolean showError = errorMessage instanceof String;
    boolean showMessage = showSuccess || showError;
    String messageType = showSuccess ? "success" : "error";
%>

<div class="shell">
    <div class="hero">
        <div class="hero-copy">
            <div class="brand-chip">Club Manager</div>
            <h1>Create your account and join the right club space.</h1>
            <p>Register as a student or manager, connect to your club, and keep your events, messages, and member information in one organized place.</p>
        </div>
        <div class="hero-list">
            <div class="hero-item">
                <strong>Fast registration</strong>
                <span>Set up your profile with the role that matches your place in the club.</span>
            </div>
            <div class="hero-item">
                <strong>Club-based access</strong>
                <span>Students and managers stay connected to the information that belongs to their own club.</span>
            </div>
            <div class="hero-item">
                <strong>Ready for communication</strong>
                <span>Once your account is created, messaging and event tracking are already part of the experience.</span>
            </div>
        </div>
    </div>

    <div class="panel">
        <form class="signup-container" action="<%= request.getContextPath() %>/SignUpServlet" method="post" id="signupForm">
            <span class="eyebrow">New Account</span>
            <h2>Create account</h2>
            <p class="intro">Fill in your personal information, choose your role, and link your account to a club.</p>

            <div class="form-grid">
                <div class="form-group">
                    <label for="firstname">First name</label>
                    <input type="text" id="firstname" name="firstname" placeholder="First name" required <%= showMessage ? "disabled" : "" %>>
                </div>

                <div class="form-group">
                    <label for="lastname">Last name</label>
                    <input type="text" id="lastname" name="lastname" placeholder="Last name" required <%= showMessage ? "disabled" : "" %>>
                </div>

                <div class="form-group full">
                    <label for="email">Email address</label>
                    <input type="email" id="email" name="email" placeholder="you@example.com" required <%= showMessage ? "disabled" : "" %>>
                </div>

                <div class="form-group full">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Create a password" required <%= showMessage ? "disabled" : "" %>>
                </div>

                <div class="form-group full">
                    <label for="confirmPassword">Confirm password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm your password" required <%= showMessage ? "disabled" : "" %>>
                </div>

                <div class="form-group full">
                    <label>Select role</label>
                    <div class="role-picker">
                        <label class="radio-option">
                            <input type="radio" name="role" value="ETUDIANT" required <%= showMessage ? "disabled" : "" %>>
                            <span class="radio-copy">
                                <strong>Student</strong>
                                <span>Join a club and follow its activities</span>
                            </span>
                        </label>
                        <label class="radio-option">
                            <input type="radio" name="role" value="RESPONSABLE" required <%= showMessage ? "disabled" : "" %>>
                            <span class="radio-copy">
                                <strong>Manager</strong>
                                <span>Manage members, events, and club communication</span>
                            </span>
                        </label>
                    </div>
                </div>

                <div class="form-group full" id="clubGroup" style="display:none;">
                    <label for="club">Select club</label>
                    <select id="club" name="club" <%= showMessage ? "disabled" : "" %>>
                        <option value="">-- Select a Club --</option>
                        <% for (String clubName : clubs) { %>
                            <option value="<%= clubName %>"><%= clubName %></option>
                        <% } %>
                    </select>
                </div>
            </div>

            <button type="submit" class="btn btn-primary" <%= showMessage ? "disabled" : "" %>>Sign Up</button>
            <button type="button" class="btn btn-secondary" onclick="window.location.href='<%= request.getContextPath() %>/views/Login.jsp'" <%= showMessage ? "disabled" : "" %>>Back to Login</button>
        </form>
    </div>
</div>

<% if (showMessage) { %>
<div class="message-overlay" id="messageOverlay">
    <div class="message-card <%= messageType.equals("success") ? "success-card" : "error-card" %>">
        <% if (messageType.equals("success")) { %>
            <div class="message-icon success-icon">OK</div>
        <% } else { %>
            <div class="message-icon error-icon">!</div>
        <% } %>
        <div class="message-title <%= messageType.equals("success") ? "success-title" : "error-title" %>">
            <% if (messageType.equals("success")) { %>Success<% } else { %>Error<% } %>
        </div>
        <div class="message-body">
            <% if (messageType.equals("success")) { %>
                Your account has been created successfully.<br>You will be redirected to the login page.
            <% } else { %>
                This email address is already registered.<br>Please use a different email or login.
            <% } %>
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
    var timer = setInterval(function() {
        seconds--;
        countdownElement.textContent = seconds;
        if (seconds <= 0) {
            clearInterval(timer);
            window.location.href = '<%= request.getContextPath() %>/views/Login.jsp';
        }
    }, 1000);

    var form = document.getElementById('signupForm');
    form.querySelectorAll('input, button, select').forEach(function(el) {
        el.disabled = true;
    });
</script>
<% } %>

<script>
    var signupForm = document.getElementById('signupForm');
    signupForm.addEventListener('submit', function(event) {
        var password = document.getElementById('password').value;
        var confirmPassword = document.getElementById('confirmPassword').value;
        if (password !== confirmPassword) {
            event.preventDefault();
            alert('Passwords do not match.');
        }
    });

    document.querySelectorAll('input[name="role"]').forEach(function(radio) {
        radio.addEventListener('change', function() {
            document.getElementById('clubGroup').style.display = 'block';
        });
    });
</script>

</body>
</html>
