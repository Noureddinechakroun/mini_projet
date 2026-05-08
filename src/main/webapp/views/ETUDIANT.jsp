<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*, net.java.model.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Etudiant Dashboard | Club Manager</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        @import url('https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700&display=swap');

        body {
            font-family: 'Inter', system-ui, -apple-system, 'Segoe UI', Roboto, Helvetica, sans-serif;
            background: #f1f5f9;
            color: #0f172a;
            line-height: 1.4;
        }
        .adm { display: flex; min-height: 100vh; }
        .sidebar {
            width: 260px;
            background: #ffffff;
            border-right: 1px solid #e2e8f0;
            padding: 1.75rem 0;
            flex-shrink: 0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.02);
        }
        .sidebar h1 {
            font-size: 1.45rem;
            font-weight: 700;
            letter-spacing: -0.3px;
            background: linear-gradient(135deg, #4f46e5, #7c3aed);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            padding: 0 1.5rem 1.2rem 1.5rem;
            border-bottom: 1px solid #eef2ff;
            margin-bottom: 1rem;
        }
        .nav-item {
            display: block;
            width: 100%;
            text-align: left;
            padding: 0.7rem 1.5rem;
            font-size: 0.9rem;
            font-weight: 500;
            background: none;
            border: none;
            cursor: pointer;
            color: #475569;
            transition: all 0.2s ease;
            border-left: 3px solid transparent;
            margin: 4px 0;
            text-decoration: none;
        }
        .nav-item.active { color: #4f46e5; background: #f5f3ff; border-left-color: #4f46e5; }
        .nav-item:hover:not(.active) { background: #f8fafc; color: #1e293b; }
        .topbar {
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 1rem;
            position: relative;
        }
        .logout-btn {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.7rem 1.1rem;
            border-radius: 999px;
            border: 1px solid #fecaca;
            background: #fff1f2;
            color: #b91c1c;
            text-decoration: none;
            font-size: 0.85rem;
            font-weight: 700;
            transition: all 0.2s ease;
        }
        .logout-btn:hover {
            background: #ffe4e6;
            color: #991b1b;
        }
        .notification-wrap {
            position: relative;
        }
        .notification-btn {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            border: 1px solid #dbe4ef;
            background: #ffffff;
            color: #1e293b;
            font-size: 1.1rem;
            font-weight: 800;
            cursor: pointer;
            box-shadow: 0 1px 3px rgba(15, 23, 42, 0.06);
            transition: all 0.2s ease;
            position: relative;
        }
        .notification-btn:hover,
        .notification-btn.open {
            background: #eff6ff;
            border-color: #93c5fd;
            color: #1d4ed8;
        }
        .notification-badge {
            position: absolute;
            top: -4px;
            right: -4px;
            min-width: 18px;
            height: 18px;
            padding: 0 5px;
            border-radius: 999px;
            background: #ef4444;
            color: #ffffff;
            font-size: 0.68rem;
            font-weight: 800;
            line-height: 18px;
            border: 2px solid #ffffff;
        }
        .notification-menu {
            display: none;
            position: absolute;
            top: calc(100% + 0.65rem);
            right: 0;
            width: 340px;
            max-width: calc(100vw - 2rem);
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            box-shadow: 0 20px 45px -18px rgba(15, 23, 42, 0.35);
            z-index: 20;
            overflow: hidden;
        }
        .notification-menu.open {
            display: block;
        }
        .notification-head {
            padding: 0.95rem 1rem;
            font-weight: 800;
            color: #0f172a;
            border-bottom: 1px solid #eef2f7;
        }
        .notification-list {
            max-height: 360px;
            overflow: auto;
        }
        .notification-item {
            display: block;
            padding: 0.85rem 1rem;
            text-decoration: none;
            color: #1e293b;
            border-bottom: 1px solid #f1f5f9;
            background: #ffffff;
        }
        .notification-item:hover {
            background: #f8fafc;
        }
        .notification-item.unread {
            background: #eff6ff;
        }
        .notification-type {
            font-size: 0.68rem;
            font-weight: 800;
            color: #2563eb;
            text-transform: uppercase;
            letter-spacing: 0.35px;
            margin-bottom: 0.25rem;
        }
        .notification-title {
            font-size: 0.9rem;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 0.2rem;
        }
        .notification-text {
            font-size: 0.78rem;
            color: #64748b;
            line-height: 1.35;
        }
        .notification-empty {
            padding: 1rem;
            color: #64748b;
            font-size: 0.85rem;
        }
        .main { flex: 1; padding: 1.8rem 2rem; overflow: auto; background: #f8fafc; }
        .section { display: none; animation: fadeIn 0.25s ease-out; }
        .section.active { display: block; }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(6px); }
            to   { opacity: 1; transform: translateY(0); }
        }
        .page-title {
            font-size: 1.75rem;
            font-weight: 600;
            letter-spacing: -0.3px;
            color: #0f172a;
            margin-bottom: 0.5rem;
        }
        .page-subtitle {
            color: #64748b;
            margin-bottom: 1.5rem;
            font-size: 0.95rem;
        }
        .stat-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
            gap: 1.25rem;
            margin-bottom: 2rem;
        }
        .stat-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 1.25rem 1rem;
            text-align: center;
            box-shadow: 0 1px 3px rgba(0,0,0,0.04);
            border: 1px solid #e9eef3;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .stat-card:hover { transform: translateY(-2px); box-shadow: 0 10px 25px -5px rgba(0,0,0,0.05); }
        .stat-label { font-size: 0.8rem; font-weight: 500; text-transform: uppercase; letter-spacing: 0.5px; color: #64748b; margin-bottom: 0.65rem; }
        .stat-val { font-size: 2.2rem; font-weight: 700; color: #0f172a; line-height: 1.2; }
        .card {
            background: #ffffff;
            border: 1px solid #e9eef3;
            border-radius: 24px;
            padding: 1.5rem;
            margin-bottom: 1.75rem;
            box-shadow: 0 1px 2px rgba(0,0,0,0.03);
            transition: box-shadow 0.2s;
        }
        .card:hover { box-shadow: 0 12px 20px -12px rgba(0,0,0,0.08); }
        .card-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.25rem;
            flex-wrap: wrap;
            gap: 0.5rem;
        }
        .card-title { font-size: 1rem; font-weight: 600; color: #1e293b; letter-spacing: -0.2px; }
        .btn-add {
            font-size: 0.8rem;
            font-weight: 500;
            padding: 0.45rem 1rem;
            background: #f1f5f9;
            border: 1px solid #cbd5e1;
            border-radius: 40px;
            cursor: pointer;
            color: #1e293b;
            transition: all 0.2s;
            text-decoration: none;
        }
        .btn-add:hover { background: #e6edf5; border-color: #94a3b8; }
        table { width: 100%; border-collapse: collapse; font-size: 0.85rem; }
        th { text-align: left; padding: 0.85rem 0.5rem 0.85rem 0; color: #64748b; font-weight: 600; border-bottom: 1px solid #e2e8f0; }
        td { padding: 0.85rem 0.5rem 0.85rem 0; border-bottom: 1px solid #f0f2f5; color: #1f2a44; vertical-align: middle; }
        tr:last-child td { border-bottom: none; }
        .modal-bg {
            display: none;
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(0,0,0,0.5);
            backdrop-filter: blur(4px);
            z-index: 1000;
            align-items: center;
            justify-content: center;
        }
        .modal-bg.open { display: flex; }
        .modal {
            background: #ffffff;
            border-radius: 28px;
            padding: 1.8rem;
            width: 450px;
            max-width: 92%;
            border: 1px solid #eef2ff;
            box-shadow: 0 25px 40px -12px rgba(0,0,0,0.2);
            animation: fadeUp 0.2s ease;
        }
        @keyframes fadeUp {
            from { opacity: 0; transform: scale(0.96); }
            to   { opacity: 1; transform: scale(1); }
        }
        .modal h3 { font-size: 1.35rem; font-weight: 600; margin-bottom: 1.25rem; color: #0f172a; }
        .form-row { margin-bottom: 1rem; }
        .form-row label {
            font-size: 0.75rem;
            font-weight: 600;
            color: #334155;
            display: block;
            margin-bottom: 0.3rem;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }
        .form-row input, .form-row textarea {
            width: 100%;
            padding: 0.6rem 0.8rem;
            border: 1px solid #cbd5e1;
            border-radius: 16px;
            font-size: 0.85rem;
            color: #0f172a;
            font-family: inherit;
            transition: 0.2s;
            background: #fefefe;
        }
        .form-row textarea { min-height: 120px; resize: vertical; }
        .form-row input:focus, .form-row textarea:focus { outline: none; border-color: #8b5cf6; box-shadow: 0 0 0 3px rgba(139,92,246,0.2); }
        .modal-btns { display: flex; gap: 0.75rem; justify-content: flex-end; margin-top: 1.5rem; }
        .btn-cancel {
            padding: 0.5rem 1.1rem;
            font-size: 0.8rem;
            font-weight: 500;
            border: 1px solid #cbd5e1;
            border-radius: 40px;
            cursor: pointer;
            background: #ffffff;
            color: #475569;
            transition: 0.15s;
        }
        .btn-cancel:hover { background: #f8fafc; }
        .btn-save {
            padding: 0.5rem 1.3rem;
            font-size: 0.8rem;
            font-weight: 600;
            border: none;
            border-radius: 40px;
            cursor: pointer;
            background: #4f46e5;
            color: white;
            transition: 0.15s;
        }
        .btn-save:hover { background: #4338ca; transform: scale(0.97); }
        .error-msg {
            background: #fef2f2;
            color: #b91c1c;
            border: 1px solid #fecaca;
            border-radius: 12px;
            padding: 0.75rem 1rem;
            margin-bottom: 1.5rem;
            font-size: 0.85rem;
        }
        .empty-row { color: #64748b; }
        .message-bubble {
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 0.9rem 1rem;
            margin-bottom: 0.9rem;
            background: #ffffff;
        }
        .message-bubble.student {
            border-color: #bfdbfe;
            background: #eff6ff;
        }
        .message-bubble.responsable {
            border-color: #d1fae5;
            background: #ecfdf5;
        }
        .message-meta {
            font-size: 0.72rem;
            color: #64748b;
            margin-bottom: 0.35rem;
            text-transform: uppercase;
            letter-spacing: 0.3px;
        }
        .message-subject {
            font-weight: 700;
            margin-bottom: 0.25rem;
            color: #0f172a;
        }
        .message-content {
            color: #334155;
            white-space: pre-wrap;
        }
        .contact-link {
            display: block;
            padding: 0.75rem 0.9rem;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            text-decoration: none;
            color: #1f2a44;
            margin-bottom: 0.8rem;
            background: #fff;
        }
        .contact-link.active {
            border-color: #818cf8;
            background: #eef2ff;
        }
        .contact-small {
            color: #64748b;
            font-size: 0.78rem;
            margin-top: 0.2rem;
        }
        .messages-layout {
            display: grid;
            grid-template-columns: 280px 1fr;
            gap: 1.25rem;
        }
        @media (max-width: 900px) {
            .messages-layout { grid-template-columns: 1fr; }
        }
        @media (max-width: 700px) {
            .sidebar { width: 80px; padding: 1rem 0; }
            .sidebar h1 { font-size: 0; padding: 0 0 1rem 0; text-align: center; }
            .sidebar h1::first-letter { font-size: 1.4rem; background: linear-gradient(135deg, #4f46e5, #7c3aed); -webkit-background-clip: text; background-clip: text; color: transparent; display: block; }
            .nav-item { padding: 0.7rem 0; text-align: center; font-size: 0.7rem; border-left: none; border-top: 2px solid transparent; }
            .nav-item.active { border-left: none; border-top-color: #4f46e5; }
            .main { padding: 1.2rem; }
            .page-title { font-size: 1.4rem; }
        }
        @media (max-width: 550px) {
            .stat-grid { grid-template-columns: repeat(2, 1fr); gap: 0.8rem; }
            th, td { font-size: 0.75rem; padding-right: 0.3rem; }
            .notification-menu {
                position: fixed;
                top: 4.5rem;
                left: 1rem;
                right: 1rem;
                width: auto;
                max-width: none;
            }
        }
        .notification-section-label {
            padding: 0.7rem 1rem 0.35rem;
            color: #64748b;
            font-size: 0.7rem;
            font-weight: 800;
            letter-spacing: 0.35px;
            text-transform: uppercase;
            background: #ffffff;
        }
        .notification-row-title {
            display: flex;
            align-items: center;
            gap: 0.4rem;
        }
        .notification-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #2563eb;
            flex-shrink: 0;
        }
    </style>
</head>
<body>
<%
    String activeSection = request.getParameter("section");
    if (!"club".equals(activeSection) && !"events".equals(activeSection) && !"messages".equals(activeSection)) {
        activeSection = "profile";
    }
    SignUp student = (SignUp) request.getAttribute("student");
    Map<String, Object> club = (Map<String, Object>) request.getAttribute("club");
    List<Map<String, Object>> events = (List<Map<String, Object>>) request.getAttribute("events");
    List<Map<String, Object>> responsables = (List<Map<String, Object>>) request.getAttribute("responsables");
    List<Map<String, Object>> messages = (List<Map<String, Object>>) request.getAttribute("messages");
    List<Map<String, Object>> unreadMessages = (List<Map<String, Object>>) request.getAttribute("unreadMessages");
    List<Map<String, Object>> eventNotifications = (List<Map<String, Object>>) request.getAttribute("eventNotifications");
    int notificationCount = (Integer) request.getAttribute("notificationCount");
    int selectedContactId = (Integer) request.getAttribute("selectedContactId");
%>
<div class="adm">
    <div class="sidebar">
        <h1>ETUD</h1>
        <a href="<%= request.getContextPath() %>/EtudiantServlet?section=profile" class="nav-item <%= activeSection.equals("profile") ? "active" : "" %>">Profile</a>
        <a href="<%= request.getContextPath() %>/EtudiantServlet?section=club" class="nav-item <%= activeSection.equals("club") ? "active" : "" %>">My Club</a>
        <a href="<%= request.getContextPath() %>/EtudiantServlet?section=events" class="nav-item <%= activeSection.equals("events") ? "active" : "" %>">Events</a>
        <a href="<%= request.getContextPath() %>/EtudiantServlet?section=messages" class="nav-item <%= activeSection.equals("messages") ? "active" : "" %>">Messages</a>
    </div>
    <div class="main">
        <div class="topbar">
            <div class="notification-wrap">
                <button type="button" class="notification-btn" id="notification-btn" aria-label="Notifications" onclick="toggleNotifications(event)">
                    &#128276;
                    <% if (notificationCount > 0) { %>
                        <span class="notification-badge"><%= notificationCount %></span>
                    <% } %>
                </button>
                <div class="notification-menu" id="notification-menu">
                    <div class="notification-head">Notifications</div>
                    <div class="notification-list">
                        <% if (eventNotifications.size() == 0 && unreadMessages.size() == 0) { %>
                            <div class="notification-empty">No notifications right now.</div>
                        <% } else { %>
                            <% if (unreadMessages.size() > 0) { %>
                                <div class="notification-section-label">Messages</div>
                                <% for (Map<String, Object> notif : unreadMessages) { %>
                                    <a class="notification-item unread" href="<%= request.getContextPath() %>/EtudiantServlet?section=messages&contact=<%= notif.get("idcr") %>">
                                        <div class="notification-type">New Message</div>
                                        <div class="notification-row-title">
                                            <span class="notification-dot"></span>
                                            <div class="notification-title"><%= notif.get("senderName") %></div>
                                        </div>
                                        <div class="notification-text"><%= notif.get("subject") %></div>
                                    </a>
                                <% } %>
                            <% } %>
                            <% if (eventNotifications.size() > 0) { %>
                                <div class="notification-section-label">Club Events</div>
                                <% for (Map<String, Object> eventNotif : eventNotifications) { %>
                                    <a class="notification-item <%= Boolean.TRUE.equals(eventNotif.get("isUnread")) ? "unread" : "" %>" href="<%= request.getContextPath() %>/EtudiantServlet?section=events">
                                        <div class="notification-type"><%= Boolean.TRUE.equals(eventNotif.get("isUnread")) ? "New Event" : "Event" %></div>
                                        <div class="notification-row-title">
                                            <% if (Boolean.TRUE.equals(eventNotif.get("isUnread"))) { %>
                                                <span class="notification-dot"></span>
                                            <% } %>
                                            <div class="notification-title"><%= eventNotif.get("title") %></div>
                                        </div>
                                        <div class="notification-text"><%= eventNotif.get("date") %> | <%= eventNotif.get("location") %></div>
                                    </a>
                                <% } %>
                            <% } %>
                        <% } %>
                    </div>
                </div>
            </div>
            <a href="<%= request.getContextPath() %>/LogoutServlet" class="logout-btn">Logout</a>
        </div>
        <% if (request.getParameter("error") instanceof String) { %>
            <div class="error-msg">Error: <%= request.getParameter("error") %></div>
        <% } %>

        <div class="section <%= activeSection.equals("profile") ? "active" : "" %>">
            <p class="page-title">Welcome <%= student.getFirstname() %> <%= student.getLastname() %></p>
            <p class="page-subtitle">This is your personal student dashboard.</p>
            <div class="stat-grid">
                <div class="stat-card"><div class="stat-label">Role</div><div class="stat-val"><%= student.getRole() %></div></div>
                <div class="stat-card"><div class="stat-label">My Club</div><div class="stat-val"><%= club.get("name") %></div></div>
                <div class="stat-card"><div class="stat-label">Club Events</div><div class="stat-val"><%= club.get("eventCount") %></div></div>
            </div>
            <div class="card">
                <div class="card-header">
                    <span class="card-title">My Information</span>
                    <a href="#" class="btn-add" onclick="openProfileModal(); return false;">Change Information</a>
                </div>
                <table>
                    <tbody>
                        <tr><th>First name</th><td><%= student.getFirstname() %></td></tr>
                        <tr><th>Last name</th><td><%= student.getLastname() %></td></tr>
                        <tr><th>Email</th><td><%= student.getEmail() %></td></tr>
                        <tr><th>Role</th><td><%= student.getRole() %></td></tr>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="section <%= activeSection.equals("club") ? "active" : "" %>">
            <p class="page-title">My Club</p>
            <p class="page-subtitle">Information about the club you are signed in.</p>
            <div class="stat-grid">
                <div class="stat-card"><div class="stat-label">Club Name</div><div class="stat-val"><%= club.get("name") %></div></div>
                <div class="stat-card"><div class="stat-label">Members</div><div class="stat-val"><%= club.get("memberCount") %></div></div>
                <div class="stat-card"><div class="stat-label">Events</div><div class="stat-val"><%= club.get("eventCount") %></div></div>
            </div>
            <div class="card">
                <div class="card-header"><span class="card-title">Club Details</span></div>
                <table>
                    <tbody>
                        <tr><th>Name</th><td><%= club.get("name") %></td></tr>
                        <tr><th>Description</th><td><%= club.get("description") %></td></tr>
                        <tr><th>Members</th><td><%= club.get("memberCount") %></td></tr>
                        <tr><th>Events</th><td><%= club.get("eventCount") %></td></tr>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="section <%= activeSection.equals("events") ? "active" : "" %>">
            <p class="page-title">Club Events</p>
            <p class="page-subtitle">Events available for <%= club.get("name") %>.</p>
            <div class="card">
                <div class="card-header"><span class="card-title">All Events</span></div>
                <table>
                    <thead>
                        <tr><th>Title</th><th>Description</th><th>Date</th><th>Location</th></tr>
                    </thead>
                    <tbody>
                        <% if (events.size() == 0) { %>
                            <tr><td colspan="4" class="empty-row">No events found for this club.</td></tr>
                        <% } else { %>
                            <% for (Map<String, Object> event : events) { %>
                                <tr>
                                    <td><%= event.get("title") %></td>
                                    <td><%= event.get("description") %></td>
                                    <td><%= event.get("date") %></td>
                                    <td><%= event.get("location") %></td>
                                </tr>
                            <% } %>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="section <%= activeSection.equals("messages") ? "active" : "" %>">
            <p class="page-title">Messages</p>
            <p class="page-subtitle">Contact a responsable and follow your conversation.</p>
            <div class="messages-layout">
                <div class="card">
                    <div class="card-header"><span class="card-title">Responsables</span></div>
                    <% if (responsables.size() == 0) { %>
                        <div class="empty-row">No responsable found for your club.</div>
                    <% } else { %>
                        <% for (Map<String, Object> resp : responsables) { %>
                            <a class="contact-link <%= selectedContactId == (Integer) resp.get("idcr") ? "active" : "" %>" href="<%= request.getContextPath() %>/EtudiantServlet?section=messages&contact=<%= resp.get("idcr") %>">
                                <div><%= resp.get("name") %></div>
                                <div class="contact-small"><%= resp.get("email") %></div>
                            </a>
                        <% } %>
                    <% } %>
                </div>
                <div>
                    <div class="card">
                        <div class="card-header"><span class="card-title">Conversation</span></div>
                        <% if (messages.size() == 0) { %>
                            <div class="empty-row">No messages yet. Start the conversation below.</div>
                        <% } else { %>
                            <% for (Map<String, Object> message : messages) { %>
                                <div class="message-bubble <%= "ETUDIANT".equals(message.get("sender")) ? "student" : "responsable" %>">
                                    <div class="message-meta"><%= message.get("sender") %> | <%= message.get("sent_at") %></div>
                                    <div class="message-subject"><%= message.get("subject") %></div>
                                    <div class="message-content"><%= message.get("content") %></div>
                                </div>
                            <% } %>
                        <% } %>
                    </div>
                    <div class="card">
                        <div class="card-header"><span class="card-title">Send a Message</span></div>
                        <% if (selectedContactId == 0) { %>
                            <div class="empty-row">Select a responsable first.</div>
                        <% } else { %>
                            <form method="post" action="<%= request.getContextPath() %>/EtudiantServlet">
                                <input type="hidden" name="action" value="sendMessage">
                                <input type="hidden" name="section" value="messages">
                                <input type="hidden" name="idcr" value="<%= selectedContactId %>">
                                <div class="form-row">
                                    <label for="subject">Subject</label>
                                    <input type="text" id="subject" name="subject" required>
                                </div>
                                <div class="form-row">
                                    <label for="content">Message</label>
                                    <textarea id="content" name="content" required></textarea>
                                </div>
                                <button type="submit" class="btn-save">Send Message</button>
                            </form>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal-bg" id="profile-modal-bg">
    <div class="modal">
        <h3>Change Information</h3>
        <form method="post" action="<%= request.getContextPath() %>/EtudiantServlet">
            <input type="hidden" name="action" value="updateProfile">
            <input type="hidden" name="section" value="profile">
            <div class="form-row">
                <label for="profile-firstname">First name</label>
                <input type="text" id="profile-firstname" name="firstname" value="<%= student.getFirstname() %>" required>
            </div>
            <div class="form-row">
                <label for="profile-lastname">Last name</label>
                <input type="text" id="profile-lastname" name="lastname" value="<%= student.getLastname() %>" required>
            </div>
            <div class="form-row">
                <label for="profile-email">Email</label>
                <input type="email" id="profile-email" name="email" value="<%= student.getEmail() %>" required>
            </div>
            <div class="form-row">
                <label for="profile-password">Password</label>
                <input type="password" id="profile-password" name="password" placeholder="Leave blank to keep current password">
            </div>
            <div class="modal-btns">
                <button type="button" class="btn-cancel" onclick="closeProfileModal()">Cancel</button>
                <button type="submit" class="btn-save">Save Changes</button>
            </div>
        </form>
    </div>
</div>

<script>
    function toggleNotifications(event) {
        event.stopPropagation();
        document.getElementById('notification-menu').classList.toggle('open');
        document.getElementById('notification-btn').classList.toggle('open');
    }

    document.addEventListener('click', function(event) {
        var menu = document.getElementById('notification-menu');
        var button = document.getElementById('notification-btn');
        if (!menu.contains(event.target) && !button.contains(event.target)) {
            menu.classList.remove('open');
            button.classList.remove('open');
        }
    });

    function openProfileModal() {
        document.getElementById('profile-modal-bg').classList.add('open');
    }

    function closeProfileModal() {
        document.getElementById('profile-modal-bg').classList.remove('open');
    }
</script>
</body>
</html>
