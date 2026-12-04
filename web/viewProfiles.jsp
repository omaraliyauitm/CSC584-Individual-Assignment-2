<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="com.profile.ProfileBean"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Student Profiles</title>
    <style>
        :root {
            --bg-dark: #0f172a;
            --card-bg: #1e293b;
            --input-bg: #0f172a;
            --border-color: #334155;
            --text-main: #f8fafc;
            --text-muted: #94a3b8;
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background-color: var(--bg-dark);
            background-image:
                radial-gradient(at 0% 0%, rgba(99, 102, 241, 0.16) 0px, transparent 50%),
                radial-gradient(at 100% 100%, rgba(168, 85, 247, 0.16) 0px, transparent 50%);
            color: var(--text-main);
            min-height: 100vh;
            padding: 28px 20px;
        }

        .container {
            max-width: 1040px;
            margin: 0 auto;
        }

        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 14px;
            margin-bottom: 22px;
        }

        h1 {
            font-size: 24px;
            font-weight: 700;
        }

        .subtitle {
            color: var(--text-muted);
            font-size: 13px;
            margin-top: 3px;
        }

        .btn {
            text-decoration: none;
            color: #f8fafc;
            background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
            padding: 10px 16px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            border: none;
            cursor: pointer;
            display: inline-block;
        }

        .btn-secondary {
            background: rgba(255, 255, 255, 0.06);
            border: 1px solid var(--border-color);
            color: #cbd5e1;
            font-weight: 500;
        }

        .search-panel {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 16px;
            padding: 16px;
            margin-bottom: 20px;
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
            align-items: center;
        }

        .search-input {
            flex: 1;
            min-width: 220px;
            background: var(--input-bg);
            border: 1px solid var(--border-color);
            border-radius: 10px;
            padding: 10px 14px;
            color: var(--text-main);
            font-size: 14px;
        }

        .search-input:focus {
            outline: none;
            border-color: #6366f1;
        }

        .alert-error {
            background: rgba(239, 68, 68, 0.14);
            border: 1px solid rgba(239, 68, 68, 0.4);
            color: #fca5a5;
            padding: 14px 18px;
            border-radius: 12px;
            margin-bottom: 18px;
            font-size: 14px;
        }

        .table-card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 18px;
            overflow-x: auto;
            box-shadow: 0 20px 40px -15px rgba(0, 0, 0, 0.45);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
            font-size: 14px;
        }

        th, td {
            padding: 14px 16px;
            border-bottom: 1px solid var(--border-color);
            vertical-align: top;
        }

        th {
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            color: var(--text-muted);
            background: rgba(15, 23, 42, 0.45);
        }

        tr:last-child td {
            border-bottom: none;
        }

        .id-code {
            font-family: monospace;
            color: #a5b4fc;
            background: rgba(99, 102, 241, 0.14);
            padding: 3px 8px;
            border-radius: 6px;
            font-size: 12px;
        }

        .delete-link {
            color: #f87171;
            text-decoration: none;
            font-size: 13px;
            font-weight: 500;
            padding: 5px 10px;
            border-radius: 8px;
            border: 1px solid rgba(248, 113, 113, 0.3);
            background: rgba(248, 113, 113, 0.08);
            display: inline-block;
        }

        .delete-link:hover {
            background: rgba(248, 113, 113, 0.18);
        }

        .empty-state {
            text-align: center;
            padding: 36px 20px;
            color: var(--text-muted);
        }
    </style>
</head>
<body>

<div class="container">
    <div class="top-bar">
        <div>
            <h1>Stored Student Profiles</h1>
            <div class="subtitle">Database: StudentProfilesDB • Table: Profile</div>
        </div>
        <a href="index.html" class="btn">+ Add New Profile</a>
    </div>

    <%
        String errorMessage = (String) request.getAttribute("errorMessage");
        String searchQuery = (String) request.getAttribute("searchQuery");
        if (searchQuery == null) {
            searchQuery = "";
        }
        List<ProfileBean> profiles = (List<ProfileBean>) request.getAttribute("profiles");
    %>

    <% if (errorMessage != null) { %>
        <div class="alert-error"><%= errorMessage %></div>
    <% } %>

    <form class="search-panel" action="ProfileServlet" method="get">
        <input
            type="text"
            name="search"
            class="search-input"
            value="<%= searchQuery %>"
            placeholder="Search by Student ID or Name..."
        >
        <button type="submit" class="btn">Search</button>
        <% if (!searchQuery.isEmpty()) { %>
            <a href="ProfileServlet" class="btn btn-secondary">Reset</a>
        <% } %>
    </form>

    <div class="table-card">
        <table>
            <thead>
                <tr>
                    <th>Student ID</th>
                    <th>Name</th>
                    <th>Programme</th>
                    <th>Email</th>
                    <th>Hobbies</th>
                    <th>Introduction</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
            <% if (profiles != null && !profiles.isEmpty()) {
                   for (ProfileBean p : profiles) { %>
                <tr>
                    <td><span class="id-code"><%= p.getStudentID() %></span></td>
                    <td><strong><%= p.getName() %></strong></td>
                    <td><%= p.getProgramme() %></td>
                    <td><%= p.getEmail() %></td>
                    <td><%= p.getHobbies() %></td>
                    <td><%= p.getIntroduction() %></td>
                    <td>
                        <a
                            class="delete-link"
                            href="ProfileServlet?deleteId=<%= java.net.URLEncoder.encode(p.getStudentID(), "UTF-8") %>"
                            onclick="return confirm('Delete this profile?');"
                        >Delete</a>
                    </td>
                </tr>
            <%     }
               } else { %>
                <tr>
                    <td colspan="7" class="empty-state">No profiles found in the database.</td>
                </tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>

</body>
</html>
