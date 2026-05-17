<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>500 — Intermission | Absolute Theatre</title>
    <link rel="stylesheet" href="/AbsoluteTheatre/css/style.css">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: var(--font-main);
            background: #0a0a0a;
            color: var(--clr-white);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* ---- Minimal Header ---- */
        .error-header {
            padding: 20px 40px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: relative;
            z-index: 10;
        }

        .error-logo {
            font-family: var(--font-display);
            font-size: 1rem;
            font-weight: 700;
            color: var(--clr-white);
            text-decoration: none;
            letter-spacing: 0.02em;
        }

        .error-nav {
            display: flex;
            gap: 32px;
            list-style: none;
        }

        .error-nav a {
            font-size: 0.82rem;
            font-weight: 500;
            color: rgba(255,255,255,0.6);
            text-decoration: none;
            transition: color 0.2s;
        }
        .error-nav a:hover { color: var(--clr-white); }

        /* ---- Curtain background ---- */
        .curtain-bg {
            position: fixed;
            inset: 0;
            z-index: 0;
            display: flex;
            overflow: hidden;
        }

        .curtain-panel {
            flex: 1;
            background: repeating-linear-gradient(
                90deg,
                #1a1a1a 0px,
                #222 4px,
                #1a1a1a 8px,
                #111 16px,
                #1a1a1a 20px
            );
            position: relative;
        }

        .curtain-panel::after {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(
                to bottom,
                rgba(0,0,0,0.3) 0%,
                transparent 30%,
                transparent 70%,
                rgba(0,0,0,0.5) 100%
            );
        }

        /* Middle gap between curtains */
        .curtain-gap {
            width: 40%;
            background: #050505;
            flex-shrink: 0;
        }

        /* ---- Content ---- */
        .error-content {
            position: relative;
            z-index: 2;
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 24px;
        }

        .error-box {
            background: var(--clr-bg);
            border-radius: var(--radius);
            padding: 52px 48px;
            text-align: center;
            max-width: 580px;
            width: 100%;
            color: var(--clr-primary);
        }

        .error-number {
            font-family: var(--font-display);
            font-size: clamp(4rem, 12vw, 7rem);
            font-weight: 900;
            color: rgba(26,26,26,0.12);
            line-height: 1;
            margin-bottom: 4px;
        }

        .error-title {
            font-family: var(--font-display);
            font-size: clamp(1.6rem, 4vw, 2.2rem);
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 0.04em;
            margin-bottom: 20px;
            color: var(--clr-primary);
        }

        .error-desc {
            font-size: 0.9rem;
            color: var(--clr-muted);
            line-height: 1.7;
            margin-bottom: 36px;
            max-width: 400px;
            margin-left: auto;
            margin-right: auto;
        }

        .error-actions {
            display: flex;
            gap: 16px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn-refresh {
            display: inline-flex;
            align-items: center;
            gap: 10px;
            background: var(--clr-primary);
            color: var(--clr-white);
            border: none;
            padding: 14px 28px;
            font-family: var(--font-main);
            font-size: 0.78rem;
            font-weight: 700;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            cursor: pointer;
            border-radius: var(--radius);
            transition: background 0.2s;
        }
        .btn-refresh:hover { background: #333; }

        .btn-contact {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: transparent;
            color: var(--clr-muted);
            border: none;
            padding: 14px 28px;
            font-family: var(--font-main);
            font-size: 0.78rem;
            font-weight: 600;
            letter-spacing: 0.08em;
            cursor: pointer;
            text-decoration: none;
            transition: color 0.2s;
        }
        .btn-contact:hover { color: var(--clr-primary); }
        .btn-contact::after { content: ' →'; }
    </style>
</head>
<body>

<!-- Curtain Background -->
<div class="curtain-bg">
    <div class="curtain-panel"></div>
    <div class="curtain-gap"></div>
    <div class="curtain-panel"></div>
</div>

<!-- Minimal Header — same as 404 -->
<header class="error-header">
    <a href="/AbsoluteTheatre/" class="error-logo">Absolute Theatre</a>
    <ul class="error-nav">
        <li><a href="/AbsoluteTheatre/shows">What's On</a></li>
    </ul>
</header>

<!-- Content -->
<div class="error-content">
    <div class="error-box">
        <div class="error-number">500</div>
        <h2 class="error-title">Intermission</h2>
        <p class="error-desc">Something went wrong behind the scenes.
           We're working to fix the technical issues and will be back
           for the second act shortly.</p>
        <div class="error-actions">
            <button class="btn-refresh" onclick="window.location.reload()">
                <svg width="14" height="14" fill="none" stroke="currentColor"
                     stroke-width="2.5" viewBox="0 0 24 24">
                    <polyline points="23 4 23 10 17 10"/>
                    <path d="M20.49 15a9 9 0 1 1-2.12-9.36L23 10"/>
                </svg>
                Refresh Page
            </button>
            <a href="/AbsoluteTheatre/contact" class="btn-contact">
                Contact Support
            </a>
        </div>
    </div>
</div>

</body>
</html>
