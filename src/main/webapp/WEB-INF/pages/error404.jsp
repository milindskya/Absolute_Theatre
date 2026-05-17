<%@ page contentType="text/html;charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>404 — Page Not Found | Absolute Theatre</title>
    <link rel="stylesheet" href="/AbsoluteTheatre/css/style.css">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            font-family: var(--font-main);
            background: #111;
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

        /* ---- Background ---- */
        .error-bg {
            position: fixed;
            inset: 0;
            background: linear-gradient(to bottom, #0a0a0a 0%, #1a1a1a 60%, #111 100%);
            z-index: 0;
        }

        /* Spotlight effect */
        .error-bg::after {
            content: '';
            position: absolute;
            top: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 300px;
            height: 70%;
            background: radial-gradient(ellipse at top,
                rgba(255,255,255,0.06) 0%,
                transparent 70%);
        }

        /* Stage floor lines */
        .stage-lines {
            position: fixed;
            bottom: 0;
            left: 0;
            right: 0;
            height: 35%;
            z-index: 0;
            overflow: hidden;
        }

        .stage-lines svg {
            width: 100%;
            height: 100%;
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
            max-width: 560px;
            width: 100%;
            color: var(--clr-primary);
        }

        .error-number {
            font-family: var(--font-display);
            font-size: clamp(5rem, 15vw, 9rem);
            font-weight: 900;
            color: var(--clr-primary);
            line-height: 1;
            margin-bottom: 8px;
        }

        .error-title {
            font-family: var(--font-display);
            font-size: 1.1rem;
            font-weight: 700;
            letter-spacing: 0.08em;
            text-transform: uppercase;
            margin-bottom: 16px;
            color: var(--clr-primary);
        }

        .error-desc {
            font-size: 0.9rem;
            color: var(--clr-muted);
            line-height: 1.7;
            margin-bottom: 36px;
        }

        .error-actions {
            display: flex;
            gap: 16px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn-error-primary {
            background: var(--clr-primary);
            color: var(--clr-white);
            border: 1.5px solid var(--clr-primary);
            padding: 14px 28px;
            font-family: var(--font-main);
            font-size: 0.78rem;
            font-weight: 700;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            cursor: pointer;
            border-radius: var(--radius);
            text-decoration: none;
            transition: background 0.2s;
        }
        .btn-error-primary:hover { background: #333; border-color: #333; }

        .btn-error-outline {
            background: transparent;
            color: var(--clr-primary);
            border: 1.5px solid var(--clr-primary);
            padding: 14px 28px;
            font-family: var(--font-main);
            font-size: 0.78rem;
            font-weight: 700;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            cursor: pointer;
            border-radius: var(--radius);
            text-decoration: none;
            transition: all 0.2s;
        }
        .btn-error-outline:hover {
            background: var(--clr-primary);
            color: var(--clr-white);
        }
    </style>
</head>
<body>

<!-- Background -->
<div class="error-bg"></div>

<!-- Stage floor perspective lines -->
<div class="stage-lines">
    <svg viewBox="0 0 1440 400" preserveAspectRatio="none" xmlns="http://www.w3.org/2000/svg">
        <line x1="720" y1="0" x2="0"    y2="400" stroke="rgba(255,255,255,0.04)" stroke-width="1"/>
        <line x1="720" y1="0" x2="160"  y2="400" stroke="rgba(255,255,255,0.04)" stroke-width="1"/>
        <line x1="720" y1="0" x2="320"  y2="400" stroke="rgba(255,255,255,0.04)" stroke-width="1"/>
        <line x1="720" y1="0" x2="480"  y2="400" stroke="rgba(255,255,255,0.04)" stroke-width="1"/>
        <line x1="720" y1="0" x2="640"  y2="400" stroke="rgba(255,255,255,0.04)" stroke-width="1"/>
        <line x1="720" y1="0" x2="800"  y2="400" stroke="rgba(255,255,255,0.04)" stroke-width="1"/>
        <line x1="720" y1="0" x2="960"  y2="400" stroke="rgba(255,255,255,0.04)" stroke-width="1"/>
        <line x1="720" y1="0" x2="1120" y2="400" stroke="rgba(255,255,255,0.04)" stroke-width="1"/>
        <line x1="720" y1="0" x2="1280" y2="400" stroke="rgba(255,255,255,0.04)" stroke-width="1"/>
        <line x1="720" y1="0" x2="1440" y2="400" stroke="rgba(255,255,255,0.04)" stroke-width="1"/>
    </svg>
</div>

<!-- Minimal Header -->
<header class="error-header">
    <a href="/AbsoluteTheatre/" class="error-logo">Absolute Theatre</a>
    <ul class="error-nav">
        <li><a href="/AbsoluteTheatre/shows">What's On</a></li>
    </ul>
</header>

<!-- Content -->
<div class="error-content">
    <div class="error-box">
        <div class="error-number">404</div>
        <h2 class="error-title">The Stage is Empty</h2>
        <p class="error-desc">We couldn't find the page you were looking for.
           Perhaps it's been moved, or the performance has already concluded.</p>
        <div class="error-actions">
            <a href="/AbsoluteTheatre/" class="btn-error-primary">
                Return Home
            </a>
            <a href="/AbsoluteTheatre/shows" class="btn-error-outline">
                View What's On
            </a>
        </div>
    </div>
</div>

</body>
</html>
