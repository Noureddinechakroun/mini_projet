<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, user-scalable=yes">
    <title>Admin Dashboard | Club Manager</title>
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
            margin-bottom: 1.5rem;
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
        .stat-val   { font-size: 2.2rem; font-weight: 700; color: #0f172a; line-height: 1.2; }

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

        .badge { display: inline-block; font-size: 0.7rem; font-weight: 600; padding: 0.2rem 0.7rem; border-radius: 30px; letter-spacing: 0.2px; }
        .badge-admin { background: #ede9fe; color: #5b21b6; }
        .badge-resp  { background: #dcfce7; color: #166534; }
        .badge-etu   { background: #dbeafe; color: #1e40af; }

        .action-btn {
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
        }

        .action-btn:hover { background: #f8fafc; border-color: #cbd5e1; }
        .action-btn.del   { color: #b91c1c; border-color: #fecaca; }
        .action-btn.del:hover  { background: #fef2f2; border-color: #f87171; }
        .action-btn.edit  { color: #2563eb; border-color: #bfdbfe; }
        .action-btn.edit:hover { background: #eff6ff; border-color: #60a5fa; }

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
        .form-row label { font-size: 0.75rem; font-weight: 600; color: #334155; display: block; margin-bottom: 0.3rem; text-transform: uppercase; letter-spacing: 0.3px; }
        .form-row input,
        .form-row select {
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

        .form-row input:focus,
        .form-row select:focus { outline: none; border-color: #8b5cf6; box-shadow: 0 0 0 3px rgba(139,92,246,0.2); }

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
    if (!"users".equals(activeSection) && !"clubs".equals(activeSection) && !"events".equals(activeSection)) {
        activeSection = "stats";
    }
    Map<String, Object> stats = (Map<String, Object>) request.getAttribute("stats");
    List<Map<String, Object>> users = (List<Map<String, Object>>) request.getAttribute("users");
    List<Map<String, Object>> clubs = (List<Map<String, Object>>) request.getAttribute("clubs");
    List<Map<String, Object>> events = (List<Map<String, Object>>) request.getAttribute("events");
    String successMessage = request.getParameter("success");
%>

<div class="adm">
    <div class="sidebar">
        <h1>ADMIN</h1>
        <a href="<%= request.getContextPath() %>/AdminServlet?section=stats"
           class="nav-item <%= activeSection.equals("stats") ? "active" : "" %>">Dashboard</a>
        <a href="<%= request.getContextPath() %>/AdminServlet?section=users"
           class="nav-item <%= activeSection.equals("users") ? "active" : "" %>">Users</a>
        <a href="<%= request.getContextPath() %>/AdminServlet?section=clubs"
           class="nav-item <%= activeSection.equals("clubs") ? "active" : "" %>">Clubs</a>
        <a href="<%= request.getContextPath() %>/AdminServlet?section=events"
           class="nav-item <%= activeSection.equals("events") ? "active" : "" %>">Events</a>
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
            <p class="page-title">Dashboard</p>
            <div class="stat-grid">
                <div class="stat-card"><div class="stat-label">Total users</div><div class="stat-val"><%= stats.get("totalUsers") %></div></div>
                <div class="stat-card"><div class="stat-label">Students</div><div class="stat-val"><%= stats.get("totalEtudiants") %></div></div>
                <div class="stat-card"><div class="stat-label">Managers</div><div class="stat-val"><%= stats.get("totalResponsables") %></div></div>
                <div class="stat-card"><div class="stat-label">Clubs</div><div class="stat-val"><%= stats.get("totalClubs") %></div></div>
                <div class="stat-card"><div class="stat-label">Events</div><div class="stat-val"><%= stats.get("totalEvents") %></div></div>
            </div>
            <div class="card">
                <div class="card-header"><span class="card-title">Members per club</span></div>
                <table>
                    <thead><tr><th>Club</th><th>Members</th></tr></thead>
                    <tbody>
                        <%
                            List<Map<String, Object>> membersPerClub = (List<Map<String, Object>>) stats.get("membersPerClub");
                            if (membersPerClub.size() == 0) {
                        %>
                            <tr><td colspan="2">No data</td></tr>
                        <%
                            } else {
                                for (Map<String, Object> row : membersPerClub) {
                        %>
                            <tr><td><%= row.get("name") %></td><td><%= row.get("count") %></td></tr>
                        <%
                                }
                            }
                        %>
                    </tbody>
                </table>
            </div>
            <div class="card">
                <div class="card-header"><span class="card-title">Upcoming events</span></div>
                <table>
                    <thead><tr><th>Title</th><th>Date</th><th>Location</th></tr></thead>
                    <tbody>
                        <%
                            List<Map<String, Object>> upcomingEvents = (List<Map<String, Object>>) stats.get("upcomingEvents");
                            if (upcomingEvents.size() == 0) {
                        %>
                            <tr><td colspan="3">No upcoming events</td></tr>
                        <%
                            } else {
                                for (Map<String, Object> ev : upcomingEvents) {
                        %>
                            <tr><td><%= ev.get("title") %></td><td><%= ev.get("date") %></td><td><%= ev.get("location") %></td></tr>
                        <%
                                }
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
        <div class="section <%= activeSection.equals("users") ? "active" : "" %>" id="sec-users">
            <p class="page-title">Users</p>
            <div class="card">
                <div class="card-header">
                    <span class="card-title">All users</span>
                    <a href="#" class="btn-add" onclick="openAddUserModal(); return false;">+ Add user</a>
                </div>
                <table>
                    <thead><tr><th>Name</th><th>Email</th><th>Role</th><th>Club</th><th>Actions</th></tr></thead>
                    <tbody>
                        <% if (users.size() == 0) { %>
                            <tr><td colspan="5">No users found</td></tr>
                        <% } else { %>
                            <% for (Map<String, Object> u : users) { %>
                                    <tr>
                                        <td><%= u.get("first_name") %> <%= u.get("last_name") %></td>
                                        <td><%= u.get("email") %></td>
                                        <td>
                                            <span class="badge <%= "ADMIN".equals(u.get("role")) ? "badge-admin" : ("RESPONSABLE".equals(u.get("role")) ? "badge-resp" : "badge-etu") %>">
                                                <%= u.get("role") %>
                                            </span>
                                        </td>
                                        <td><%= u.get("clubName") instanceof String ? u.get("clubName") : "-" %></td>
                                        <td>
                                            <button class="action-btn edit"
                                                onclick="openEditUserModal(<%= u.get("idu") %>, '<%= u.get("first_name") %>', '<%= u.get("last_name") %>', '<%= u.get("email") %>', '<%= u.get("role") %>', '<%= u.get("clubId") instanceof String ? u.get("clubId") : "" %>')">
                                                Edit
                                            </button>
                                            <form method="post" action="<%= request.getContextPath() %>/AdminServlet"
                                                  style="display:inline"
                                                  onsubmit="return confirm('Delete this user?')">
                                                <input type="hidden" name="action" value="deleteUser">
                                                <input type="hidden" name="id"     value="<%= u.get("idu") %>">
                                                <input type="hidden" name="role"   value="<%= u.get("role") %>">
                                                <input type="hidden" name="section" value="users">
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
        <div class="section <%= activeSection.equals("clubs") ? "active" : "" %>" id="sec-clubs">
            <p class="page-title">Clubs</p>
            <div class="card">
                <div class="card-header">
                    <span class="card-title">All clubs</span>
                    <a href="#" class="btn-add" onclick="openAddClubModal(); return false;">+ Add club</a>
                </div>
                <table>
                    <thead><tr><th>Name</th><th>Description</th><th>Actions</th></tr></thead>
                    <tbody>
                        <% if (clubs.size() == 0) { %>
                            <tr><td colspan="3">No clubs found</td></tr>
                        <% } else { %>
                            <% for (Map<String, Object> c : clubs) { %>
                                    <tr>
                                        <td><%= c.get("name") %></td>
                                        <td><%= c.get("description") %></td>
                                        <td>
                                            <button class="action-btn edit"
                                                onclick="openEditClubModal(<%= c.get("idc") %>, '<%= c.get("name") %>', '<%= c.get("description") %>')">
                                                Edit
                                            </button>
                                            <form method="post" action="<%= request.getContextPath() %>/AdminServlet"
                                                  style="display:inline"
                                                  onsubmit="return confirm('Delete this club?')">
                                                <input type="hidden" name="action" value="deleteClub">
                                                <input type="hidden" name="id"     value="<%= c.get("idc") %>">
                                                <input type="hidden" name="section" value="clubs">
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
                    <span class="card-title">All events</span>
                    <a href="#" class="btn-add" onclick="openAddEventModal(); return false;">+ Add event</a>
                </div>
                <table>
                    <thead><tr><th>Title</th><th>Date</th><th>Location</th><th>Club</th><th>Actions</th></tr></thead>
                    <tbody>
                        <% if (events.size() == 0) { %>
                            <tr><td colspan="5">No events found</td></tr>
                        <% } else { %>
                            <% for (Map<String, Object> ev : events) { %>
                                    <tr>
                                        <td><%= ev.get("title") %></td>
                                        <td><%= ev.get("date") %></td>
                                        <td><%= ev.get("location") %></td>
                                        <td><%= ev.get("clubName") %></td>
                                        <td>
                                            <button class="action-btn edit"
                                                onclick="openEditEventModal(<%= ev.get("ide") %>, '<%= ev.get("title") %>', '<%= ev.get("description") instanceof String ? ev.get("description") : "" %>', '<%= ev.get("date") %>', '<%= ev.get("location") %>', <%= ev.get("idc") %>)">
                                                Edit
                                            </button>
                                            <form method="post" action="<%= request.getContextPath() %>/AdminServlet"
                                                  style="display:inline"
                                                  onsubmit="return confirm('Delete this event?')">
                                                <input type="hidden" name="action" value="deleteEvent">
                                                <input type="hidden" name="id"     value="<%= ev.get("ide") %>">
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
    </div>
</div>
<div class="modal-bg" id="modal-bg">
    <div class="modal">
        <h3 id="modal-title">Add</h3>
        <form id="modal-form" method="post" action="<%= request.getContextPath() %>/AdminServlet" onsubmit="return validateModalPassword()">
            <input type="hidden" name="action"  id="f-action">
            <input type="hidden" name="id"      id="f-id">
            <input type="hidden" name="section" id="f-section" value="<%= activeSection %>">
            <div id="modal-body"></div>
            <div class="modal-btns">
                <button type="button" class="btn-cancel" onclick="closeModal()">Cancel</button>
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
    
    var clubsList = [
        <% for (int i = 0; i < clubs.size(); i++) { %>
            <% Map<String, Object> c = clubs.get(i); %>
            {id: "<%= c.get("idc") %>", name: "<%= c.get("name") %>"}<%= i < clubs.size() - 1 ? "," : "" %>
        <% } %>
    ];

    function closeModal() {
        document.getElementById('modal-bg').classList.remove('open');
    }

    function openModal(titleText, actionValue, idValue, html) {
        var title  = document.getElementById('modal-title');
        var body   = document.getElementById('modal-body');
        var action = document.getElementById('f-action');
        var fid    = document.getElementById('f-id');

        title.textContent = titleText;
        action.value = actionValue;
        fid.value = idValue || '';
        body.innerHTML = html;
        document.getElementById('modal-bg').classList.add('open');
    }

    function getClubOptions(selectedClubId) {
        var clubOptions = '<option value="">-- Select Club --</option>';
        clubsList.forEach(function(c) {
            clubOptions += '<option value="' + c.id + '"' + (selectedClubId == c.id ? ' selected' : '') + '>' + c.name + '</option>';
        });
        return clubOptions;
    }

    function getUserForm(firstName, lastName, email, role, clubId, isEdit) {
        return '' +
            '<div class="form-row"><label>First name</label><input name="firstname" id="m-fn" placeholder="First name" value="' + (firstName || '') + '"></div>' +
            '<div class="form-row"><label>Last name</label><input name="lastname" id="m-ln" placeholder="Last name" value="' + (lastName || '') + '"></div>' +
            '<div class="form-row"><label>Email</label><input name="email" id="m-em" type="email" placeholder="email@example.com" value="' + (email || '') + '"></div>' +
            '<div class="form-row"><label>Password' + (isEdit ? ' (leave blank to keep)' : '') + '</label><input name="password" id="m-pw" type="password" placeholder="Password"' + (isEdit ? '' : ' required') + '></div>' +
            '<div class="form-row"><label>Confirm password</label><input name="confirmPassword" id="m-confirm-pw" type="password" placeholder="Confirm password"' + (isEdit ? '' : ' required') + '></div>' +
            '<div class="form-row"><label>Role</label><select name="role" id="m-role" onchange="toggleClubField()">' +
                '<option value="ETUDIANT"' + (role === 'ETUDIANT' ? ' selected' : '') + '>Student</option>' +
                '<option value="RESPONSABLE"' + (role === 'RESPONSABLE' ? ' selected' : '') + '>Manager</option>' +
                '<option value="ADMIN"' + (role === 'ADMIN' ? ' selected' : '') + '>Admin</option>' +
            '</select></div>' +
            '<div class="form-row" id="club-field-row"><label>Club</label><select name="clubId" id="m-club">' + getClubOptions(clubId) + '</select></div>';
    }

    function openAddUserModal() {
        openModal('Add user', 'addUser', '', getUserForm('', '', '', 'ETUDIANT', '', false));
        toggleClubField();
    }

    function openEditUserModal(id, firstName, lastName, email, role, clubId) {
        openModal('Edit user', 'updateUser', id, getUserForm(firstName, lastName, email, role, clubId, true));
        toggleClubField();
    }

    function getClubForm(name, description) {
        return '' +
            '<div class="form-row"><label>Name</label><input name="name" id="m-cn" placeholder="Club name" value="' + (name || '') + '"></div>' +
            '<div class="form-row"><label>Description</label><input name="description" id="m-cd" placeholder="Description" value="' + (description || '') + '"></div>';
    }

    function openAddClubModal() {
        openModal('Add club', 'addClub', '', getClubForm('', ''));
    }

    function openEditClubModal(id, name, description) {
        openModal('Edit club', 'updateClub', id, getClubForm(name, description));
    }

    function getEventForm(title, description, date, location, clubId) {
        var formattedDate = date ? date.replace(' ', 'T') : '';
        return '' +
            '<div class="form-row"><label>Title</label><input name="title" id="m-et" placeholder="Event title" value="' + (title || '') + '"></div>' +
            '<div class="form-row"><label>Description</label><input name="description" id="m-ed" placeholder="Description" value="' + (description || '') + '"></div>' +
            '<div class="form-row"><label>Date</label><input name="date" id="m-edt" type="datetime-local" value="' + formattedDate + '"></div>' +
            '<div class="form-row"><label>Location</label><input name="location" id="m-el" placeholder="Location" value="' + (location || '') + '"></div>' +
            '<div class="form-row"><label>Club</label><select name="idc" id="m-ec">' + getClubOptions(clubId) + '</select></div>';
    }

    function openAddEventModal() {
        openModal('Add event', 'addEvent', '', getEventForm('', '', '', '', ''));
    }

    function openEditEventModal(id, title, description, date, location, clubId) {
        openModal('Edit event', 'updateEvent', id, getEventForm(title, description, date, location, clubId));
    }

    function toggleClubField() {
        var role = document.getElementById('m-role');
        var row  = document.getElementById('club-field-row');
        if (!role || !row) return;
        row.style.display = (role.value === 'ETUDIANT' || role.value === 'RESPONSABLE') ? 'block' : 'none';
    }

    function validateModalPassword() {
        var action = document.getElementById('f-action').value;
        var password = document.getElementById('m-pw');
        var confirmPassword = document.getElementById('m-confirm-pw');
        if (!password || !confirmPassword) return true;
        if (action === 'addUser' || password.value.trim() !== '') {
            if (password.value !== confirmPassword.value) {
                alert('Passwords do not match.');
                return false;
            }
        }
        return true;
    }
</script>
</body>
</html>
