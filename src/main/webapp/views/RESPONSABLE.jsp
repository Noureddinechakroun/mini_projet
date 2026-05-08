<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*, net.java.model.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Responsable Dashboard | Club Manager</title>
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
            margin-bottom: 1rem;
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
        .action-btn {
            display: inline-block;
            font-size: 0.7rem;
            font-weight: 500;
            padding: 0.25rem 0.7rem;
            border: 1px solid #e2e8f0;
            border-radius: 30px;
            cursor: pointer;
            background: white;
            color: #475569;
            transition: all 0.15s;
            margin-right: 0.3rem;
            text-decoration: none;
        }
        .action-btn:hover { background: #f8fafc; border-color: #cbd5e1; }
        .action-btn.del { color: #b91c1c; border-color: #fecaca; }
        .action-btn.del:hover { background: #fef2f2; border-color: #f87171; }
        .action-btn.edit { color: #2563eb; border-color: #bfdbfe; }
        .action-btn.edit:hover { background: #eff6ff; border-color: #60a5fa; }
        .action-btn.contact { color: #047857; border-color: #a7f3d0; }
        .action-btn.contact:hover { background: #ecfdf5; border-color: #34d399; }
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
        .success-toast {
            position: fixed;
            top: 1.25rem;
            right: 1.25rem;
            z-index: 1500;
            max-width: 360px;
            padding: 0.85rem 1rem;
            border-radius: 14px;
            border: 1px solid #bbf7d0;
            background: #f0fdf4;
            color: #166534;
            box-shadow: 0 18px 35px -20px rgba(22, 101, 52, 0.45);
            font-size: 0.9rem;
            font-weight: 600;
            transition: opacity 0.25s ease, transform 0.25s ease;
        }
        .success-toast.hide {
            opacity: 0;
            transform: translateY(-8px);
            pointer-events: none;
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
        .unread-badge {
            display: inline-block;
            background: #fee2e2;
            color: #b91c1c;
            border-radius: 20px;
            font-size: 0.72rem;
            font-weight: 700;
            padding: 0.15rem 0.5rem;
            margin-left: 0.4rem;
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
            .card-header { flex-direction: column; align-items: flex-start; }
            th, td { font-size: 0.75rem; padding-right: 0.3rem; }
        }
    </style>
</head>
<body>
<%
    String activeSection = request.getParameter("section");
    if (!"members".equals(activeSection) && !"events".equals(activeSection) && !"messages".equals(activeSection)) {
        activeSection = "stats";
    }
    Responsable responsable = (Responsable) request.getAttribute("responsable");
    List<SignUp> members = (List<SignUp>) request.getAttribute("members");
    List<Map<String, Object>> events = (List<Map<String, Object>>) request.getAttribute("events");
    List<Map<String, Object>> studentContacts = (List<Map<String, Object>>) request.getAttribute("studentContacts");
    List<Map<String, Object>> messages = (List<Map<String, Object>>) request.getAttribute("messages");
    int selectedStudentId = (Integer) request.getAttribute("selectedStudentId");
    String successMessage = request.getParameter("success");
%>
<div class="adm">
    <div class="sidebar">
        <h1>RESP</h1>
        <a href="<%= request.getContextPath() %>/ResponsableServlet?section=stats" class="nav-item <%= activeSection.equals("stats") ? "active" : "" %>">Dashboard</a>
        <a href="<%= request.getContextPath() %>/ResponsableServlet?section=members" class="nav-item <%= activeSection.equals("members") ? "active" : "" %>">Members</a>
        <a href="<%= request.getContextPath() %>/ResponsableServlet?section=events" class="nav-item <%= activeSection.equals("events") ? "active" : "" %>">Events</a>
        <a href="<%= request.getContextPath() %>/ResponsableServlet?section=messages" class="nav-item <%= activeSection.equals("messages") ? "active" : "" %>">Messages</a>
    </div>

    <div class="main">
        <div class="topbar">
            <a href="<%= request.getContextPath() %>/LogoutServlet" class="logout-btn">Logout</a>
        </div>
        <% if (request.getParameter("error") instanceof String) { %>
            <div class="error-msg">Error: <%= request.getParameter("error") %></div>
        <% } %>
        <% if (successMessage instanceof String && !successMessage.isEmpty()) { %>
            <div class="success-toast" id="success-toast"><%= successMessage %></div>
        <% } %>

        <div class="section <%= activeSection.equals("stats") ? "active" : "" %>" id="sec-stats">
            <p class="page-title">Hello <%= responsable.getManagerName() %></p>
            <p class="page-subtitle">Everything here is for <%= responsable.getClubName() %> only.</p>
            <div class="stat-grid">
                <div class="stat-card"><div class="stat-label">My Club</div><div class="stat-val"><%= responsable.getClubName() %></div></div>
                <div class="stat-card"><div class="stat-label">Members</div><div class="stat-val"><%= responsable.getMemberCount() %></div></div>
                <div class="stat-card"><div class="stat-label">Events</div><div class="stat-val"><%= responsable.getEventCount() %></div></div>
            </div>
            <div class="card">
                <div class="card-header"><span class="card-title">Recent Club Members</span></div>
                <table>
                    <thead><tr><th>Name</th><th>Email</th></tr></thead>
                    <tbody>
                        <% if (members.size() == 0) { %>
                            <tr><td colspan="2" class="empty-row">No members found for this club.</td></tr>
                        <% } else { %>
                            <% for (SignUp member : members) { %>
                                <tr>
                                    <td><%= member.getFirstname() %> <%= member.getLastname() %></td>
                                    <td><%= member.getEmail() %></td>
                                </tr>
                            <% } %>
                        <% } %>
                    </tbody>
                </table>
            </div>
            <div class="card">
                <div class="card-header"><span class="card-title">Club Events</span></div>
                <table>
                    <thead><tr><th>Title</th><th>Date</th><th>Location</th></tr></thead>
                    <tbody>
                        <% if (events.size() == 0) { %>
                            <tr><td colspan="3" class="empty-row">No events found for this club.</td></tr>
                        <% } else { %>
                            <% for (Map<String, Object> event : events) { %>
                                <tr>
                                    <td><%= event.get("title") %></td>
                                    <td><%= event.get("date") %></td>
                                    <td><%= event.get("location") %></td>
                                </tr>
                            <% } %>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="section <%= activeSection.equals("members") ? "active" : "" %>" id="sec-members">
            <p class="page-title">Members</p>
            <div class="card">
                <div class="card-header">
                    <span class="card-title">All members of <%= responsable.getClubName() %></span>
                    <a href="#" class="btn-add" onclick="openAddMemberModal(); return false;">+ Add member</a>
                </div>
                <table>
                    <thead><tr><th>Name</th><th>Email</th><th>Actions</th></tr></thead>
                    <tbody>
                        <% if (members.size() == 0) { %>
                            <tr><td colspan="3" class="empty-row">No members found for this club.</td></tr>
                        <% } else { %>
                            <% for (SignUp member : members) { %>
                                <tr>
                                    <td>
                                        <span class="member-firstname" style="display:none;"><%= member.getFirstname() %></span>
                                        <span class="member-lastname" style="display:none;"><%= member.getLastname() %></span>
                                        <span><%= member.getFirstname() %> <%= member.getLastname() %></span>
                                    </td>
                                    <td class="member-email"><%= member.getEmail() %></td>
                                    <td>
                                        <a class="action-btn contact" href="<%= request.getContextPath() %>/ResponsableServlet?section=messages&student=<%= member.getIdu() %>">Contact</a>
                                        <button class="action-btn edit" onclick="openEditMemberModalFromRow(this, '<%= member.getIdu() %>')">Edit</button>
                                        <form method="post" action="<%= request.getContextPath() %>/ResponsableServlet" style="display:inline" onsubmit="return confirm('Delete this member?')">
                                            <input type="hidden" name="action" value="deleteMember">
                                            <input type="hidden" name="id" value="<%= member.getIdu() %>">
                                            <input type="hidden" name="section" value="members">
                                            <button type="submit" class="action-btn del">Delete</button>
                                        </form>
                                    </td>
                                </tr>
                            <% } %>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="section <%= activeSection.equals("events") ? "active" : "" %>" id="sec-events">
            <p class="page-title">Events</p>
            <div class="card">
                <div class="card-header">
                    <span class="card-title">All events of <%= responsable.getClubName() %></span>
                    <a href="#" class="btn-add" onclick="openAddEventModal(); return false;">+ Add event</a>
                </div>
                <table>
                    <thead><tr><th>Title</th><th>Description</th><th>Date</th><th>Location</th><th>Actions</th></tr></thead>
                    <tbody>
                        <% if (events.size() == 0) { %>
                            <tr><td colspan="5" class="empty-row">No events found for this club.</td></tr>
                        <% } else { %>
                            <% for (Map<String, Object> event : events) { %>
                                <tr>
                                    <td class="event-title"><%= event.get("title") %></td>
                                    <td class="event-description"><%= event.get("description") %></td>
                                    <td class="event-date"><%= event.get("date") %></td>
                                    <td class="event-location"><%= event.get("location") %></td>
                                    <td>
                                        <button class="action-btn edit" onclick="openEditEventModalFromRow(this, '<%= event.get("ide") %>')">Edit</button>
                                        <form method="post" action="<%= request.getContextPath() %>/ResponsableServlet" style="display:inline" onsubmit="return confirm('Delete this event?')">
                                            <input type="hidden" name="action" value="deleteEvent">
                                            <input type="hidden" name="id" value="<%= event.get("ide") %>">
                                            <input type="hidden" name="section" value="events">
                                            <button type="submit" class="action-btn del">Delete</button>
                                        </form>
                                    </td>
                                </tr>
                            <% } %>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="section <%= activeSection.equals("messages") ? "active" : "" %>" id="sec-messages">
            <p class="page-title">Messages</p>
            <p class="page-subtitle">Read student messages and reply directly.</p>
            <div class="messages-layout">
                <div class="card">
                    <div class="card-header"><span class="card-title">Students</span></div>
                    <% if (studentContacts.size() == 0) { %>
                        <div class="empty-row">No students found for this club.</div>
                    <% } else { %>
                        <% for (Map<String, Object> contact : studentContacts) { %>
                            <a class="contact-link <%= selectedStudentId == (Integer) contact.get("idu") ? "active" : "" %>" href="<%= request.getContextPath() %>/ResponsableServlet?section=messages&student=<%= contact.get("idu") %>">
                                <div>
                                    <%= contact.get("name") %>
                                    <% if ((Integer) contact.get("unreadCount") > 0) { %>
                                        <span class="unread-badge"><%= contact.get("unreadCount") %></span>
                                    <% } %>
                                </div>
                                <div class="contact-small"><%= contact.get("email") %></div>
                            </a>
                        <% } %>
                    <% } %>
                </div>
                <div>
                    <div class="card">
                        <div class="card-header"><span class="card-title">Conversation</span></div>
                        <% if (selectedStudentId == 0) { %>
                            <div class="empty-row">Select a student to view messages.</div>
                        <% } else if (messages.size() == 0) { %>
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
                        <div class="card-header"><span class="card-title">Reply</span></div>
                        <% if (selectedStudentId == 0) { %>
                            <div class="empty-row">Select a student first.</div>
                        <% } else { %>
                            <form method="post" action="<%= request.getContextPath() %>/ResponsableServlet">
                                <input type="hidden" name="action" value="sendReply">
                                <input type="hidden" name="section" value="messages">
                                <input type="hidden" name="studentId" value="<%= selectedStudentId %>">
                                <div class="form-row">
                                    <label for="reply-subject">Subject</label>
                                    <input type="text" id="reply-subject" name="subject" required>
                                </div>
                                <div class="form-row">
                                    <label for="reply-content">Message</label>
                                    <textarea id="reply-content" name="content" required></textarea>
                                </div>
                                <button type="submit" class="btn-save">Send Reply</button>
                            </form>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="modal-bg" id="member-modal-bg">
    <div class="modal">
        <h3 id="member-modal-title">Add member</h3>
        <form method="post" action="<%= request.getContextPath() %>/ResponsableServlet" onsubmit="return validateMemberPassword()">
            <input type="hidden" name="action" id="member-action">
            <input type="hidden" name="id" id="member-id">
            <input type="hidden" name="section" value="members">
            <div class="form-row">
                <label for="member-firstname">First name</label>
                <input type="text" id="member-firstname" name="firstname" required>
            </div>
            <div class="form-row">
                <label for="member-lastname">Last name</label>
                <input type="text" id="member-lastname" name="lastname" required>
            </div>
            <div class="form-row">
                <label for="member-email">Email</label>
                <input type="email" id="member-email" name="email" required>
            </div>
            <div class="form-row">
                <label for="member-password">Password</label>
                <input type="password" id="member-password" name="password" placeholder="Required for new member">
            </div>
            <div class="form-row">
                <label for="member-confirm-password">Confirm password</label>
                <input type="password" id="member-confirm-password" name="confirmPassword" placeholder="Confirm password">
            </div>
            <div class="modal-btns">
                <button type="button" class="btn-cancel" onclick="closeMemberModal()">Cancel</button>
                <button type="submit" class="btn-save">Save</button>
            </div>
        </form>
    </div>
</div>

<div class="modal-bg" id="event-modal-bg">
    <div class="modal">
        <h3 id="event-modal-title">Add event</h3>
        <form method="post" action="<%= request.getContextPath() %>/ResponsableServlet">
            <input type="hidden" name="action" id="event-action">
            <input type="hidden" name="id" id="event-id">
            <input type="hidden" name="section" value="events">
            <div class="form-row">
                <label for="event-title">Title</label>
                <input type="text" id="event-title" name="title" required>
            </div>
            <div class="form-row">
                <label for="event-description">Description</label>
                <input type="text" id="event-description" name="description" required>
            </div>
            <div class="form-row">
                <label for="event-date">Date</label>
                <input type="datetime-local" id="event-date" name="date" required>
            </div>
            <div class="form-row">
                <label for="event-location">Location</label>
                <input type="text" id="event-location" name="location" required>
            </div>
            <div class="modal-btns">
                <button type="button" class="btn-cancel" onclick="closeEventModal()">Cancel</button>
                <button type="submit" class="btn-save">Save</button>
            </div>
        </form>
    </div>
</div>

<script>
    var successToast = document.getElementById('success-toast');
    if (successToast) {
        setTimeout(function() {
            successToast.classList.add('hide');
        }, 5000);
    }

    function closeMemberModal() {
        document.getElementById('member-modal-bg').classList.remove('open');
    }

    function closeEventModal() {
        document.getElementById('event-modal-bg').classList.remove('open');
    }

    function fillMemberModal(titleText, actionValue, id, firstName, lastName, email, passwordPlaceholder, passwordRequired) {
        document.getElementById('member-modal-bg').classList.add('open');
        document.getElementById('member-modal-title').textContent = titleText;
        document.getElementById('member-action').value = actionValue;
        document.getElementById('member-id').value = id || '';
        document.getElementById('member-firstname').value = firstName || '';
        document.getElementById('member-lastname').value = lastName || '';
        document.getElementById('member-email').value = email || '';
        document.getElementById('member-password').value = '';
        document.getElementById('member-confirm-password').value = '';
        document.getElementById('member-password').placeholder = passwordPlaceholder;
        document.getElementById('member-password').required = passwordRequired;
        document.getElementById('member-confirm-password').required = passwordRequired;
    }

    function openAddMemberModal() {
        fillMemberModal('Add member', 'addMember', '', '', '', '', 'Required for new member', true);
    }

    function openEditMemberModal(id, firstName, lastName, email) {
        fillMemberModal('Edit member', 'updateMember', id, firstName, lastName, email, 'Leave blank to keep current password', false);
    }

    function openEditMemberModalFromRow(button, id) {
        var row = button.closest('tr');
        var firstName = row.querySelector('.member-firstname').textContent;
        var lastName = row.querySelector('.member-lastname').textContent;
        var email = row.querySelector('.member-email').textContent;
        openEditMemberModal(id, firstName, lastName, email);
    }

    function fillEventModal(titleText, actionValue, id, title, description, date, location) {
        document.getElementById('event-modal-bg').classList.add('open');
        document.getElementById('event-modal-title').textContent = titleText;
        document.getElementById('event-action').value = actionValue;
        document.getElementById('event-id').value = id || '';
        document.getElementById('event-title').value = title || '';
        document.getElementById('event-description').value = description || '';
        document.getElementById('event-date').value = date ? date.replace(' ', 'T') : '';
        document.getElementById('event-location').value = location || '';
    }

    function openAddEventModal() {
        fillEventModal('Add event', 'addEvent', '', '', '', '', '');
    }

    function openEditEventModal(id, title, description, date, location) {
        fillEventModal('Edit event', 'updateEvent', id, title, description, date, location);
    }

    function openEditEventModalFromRow(button, id) {
        var row = button.closest('tr');
        var title = row.querySelector('.event-title').textContent;
        var description = row.querySelector('.event-description').textContent;
        var date = row.querySelector('.event-date').textContent;
        var location = row.querySelector('.event-location').textContent;
        openEditEventModal(id, title, description, date, location);
    }

    function validateMemberPassword() {
        var action = document.getElementById('member-action').value;
        var password = document.getElementById('member-password').value;
        var confirmPassword = document.getElementById('member-confirm-password').value;
        if (action === 'addMember' || password.trim() !== '') {
            if (password !== confirmPassword) {
                alert('Passwords do not match.');
                return false;
            }
        }
        return true;
    }
</script>
</body>
</html>
