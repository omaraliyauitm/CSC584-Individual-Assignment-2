<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Saved — ${profile.name}</title>
    <style>
        :root {
            --bg-dark: #0f172a;
            --card-bg: #1e293b;
            --box-bg: #0f172a;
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
            padding: 24px;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card {
            background: var(--card-bg);
            border: 1px solid var(--border-color);
            border-radius: 22px;
            overflow: hidden;
            width: 100%;
            max-width: 560px;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
        }

        .banner {
            height: 105px;
            background: linear-gradient(120deg, #4f46e5, #9333ea, #ec4899);
        }

        .content {
            padding: 0 36px 32px 36px;
        }

        .avatar-row {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            margin-top: -40px;
            margin-bottom: 18px;
            gap: 12px;
        }

        .avatar {
            width: 80px;
            height: 80px;
            border-radius: 20px;
            background: var(--bg-dark);
            border: 4px solid var(--card-bg);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            font-weight: 700;
            color: #a5b4fc;
            text-transform: uppercase;
        }

        .id-pill {
            background: rgba(99, 102, 241, 0.16);
            border: 1px solid rgba(99, 102, 241, 0.35);
            color: #a5b4fc;
            padding: 6px 14px;
            border-radius: 999px;
            font-size: 13px;
            font-weight: 600;
            font-family: monospace;
        }

        .status-tag {
            display: inline-block;
            font-size: 12px;
            color: #34d399;
            background: rgba(16, 185, 129, 0.12);
            border: 1px solid rgba(16, 185, 129, 0.25);
            padding: 3px 10px;
            border-radius: 999px;
            margin-bottom: 10px;
        }

        h1 {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .programme {
            color: var(--text-muted);
            font-size: 14px;
            margin-bottom: 22px;
        }

        .bento-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 14px;
        }

        .bento-box {
            background: var(--box-bg);
            border: 1px solid var(--border-color);
            border-radius: 14px;
            padding: 15px;
        }

        .bento-full {
            grid-column: 1 / -1;
        }

        .box-label {
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: var(--text-muted);
            font-weight: 600;
            margin-bottom: 6px;
        }

        .box-value {
            font-size: 14px;
            color: var(--text-main);
            word-break: break-word;
            line-height: 1.5;
        }

        .actions {
            margin-top: 24px;
            display: flex;
            justify-content: space-between;
            gap: 12px;
            flex-wrap: wrap;
        }

        .btn {
            text-decoration: none;
            color: #cbd5e1;
            font-size: 14px;
            font-weight: 500;
            padding: 10px 16px;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid var(--border-color);
            transition: all 0.2s ease;
        }

        .btn:hover {
            background: rgba(255, 255, 255, 0.1);
            color: #ffffff;
        }

        .btn-primary {
            background: linear-gradient(135deg, #6366f1 0%, #8b5cf6 100%);
            border: none;
            color: #ffffff;
            font-weight: 600;
        }

        @media (max-width: 500px) {
            .bento-grid {
                grid-template-columns: 1fr;
            }
            .content {
                padding: 0 22px 24px 22px;
            }
        }
    </style>
</head>
<body>

<div class="card">
    <div class="banner"></div>
    <div class="content">
        <div class="avatar-row">
            <div class="avatar">
                ${not empty profile.name ? profile.name.substring(0, 1) : 'S'}
            </div>
            <div class="id-pill">ID: ${profile.studentID}</div>
        </div>

        <span class="status-tag">✓ Saved to Database</span>
        <h1>${profile.name}</h1>
        <div class="programme">${profile.programme}</div>

        <div class="bento-grid">
            <div class="bento-box">
                <div class="box-label">Email Address</div>
                <div class="box-value">${profile.email}</div>
            </div>

            <div class="bento-box">
                <div class="box-label">Hobbies</div>
                <div class="box-value">${profile.hobbies}</div>
            </div>

            <div class="bento-box bento-full">
                <div class="box-label">Self-Introduction</div>
                <div class="box-value">${profile.introduction}</div>
            </div>
        </div>

        <div class="actions">
            <a href="index.html" class="btn">← Add Another Profile</a>
            <a href="ProfileServlet" class="btn btn-primary">View All Profiles →</a>
        </div>
    </div>
</div>

</body>
</html>
