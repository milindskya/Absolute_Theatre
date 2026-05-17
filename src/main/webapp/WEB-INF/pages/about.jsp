<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About | Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    <style>
        body { background: var(--clr-bg); }

        /* ---- Hero ---- */
        .about-hero {
            position: relative;
            height: 70vh;
            min-height: 480px;
            background: #111;
            display: flex;
            align-items: flex-end;
            overflow: hidden;
        }
        .about-hero-bg {
		    position: absolute;
		    inset: 0;
		    /* Keeps a dark base in case the image fails to load */
		    background-color: #111; 
		    background-image: linear-gradient(135deg, rgba(10,10,10,0.7) 0%, rgba(26,26,26,0.5) 100%), 
		                      url('${pageContext.request.contextPath}/images/about.png');
		    background-size: cover;
		    background-position: center;
		    background-repeat: no-repeat;
		}
        .about-hero-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(to top, rgba(0,0,0,0.7) 0%, transparent 60%);
        }
        .about-hero-content {
            position: relative;
            z-index: 2;
            padding: 0 64px 64px;
            max-width: 800px;
        }
        .about-hero-content h1 {
            font-family: var(--font-display);
            font-size: clamp(3rem, 8vw, 6rem);
            font-weight: 900;
            color: var(--clr-white);
            text-transform: uppercase;
            line-height: 0.95;
            letter-spacing: -0.02em;
        }

        /* ---- Legacy Section ---- */
        .about-legacy {
            padding: 80px 64px;
            display: grid;
            grid-template-columns: 1fr 1.4fr;
            gap: 80px;
            align-items: start;
            background: var(--clr-bg);
            max-width: 1200px;
            margin: 0 auto;
        }
        .about-legacy-left .legacy-label {
            font-size: 0.68rem;
            font-weight: 700;
            letter-spacing: 0.18em;
            text-transform: uppercase;
            color: var(--clr-muted);
            margin-bottom: 20px;
            display: block;
        }
        .about-legacy-left h2 {
            font-family: var(--font-display);
            font-size: 2rem;
            font-weight: 700;
            line-height: 1.15;
            color: var(--clr-primary);
        }
        .about-legacy-right p {
            font-size: 0.95rem;
            color: var(--clr-text);
            line-height: 1.85;
            margin-bottom: 20px;
        }
        .about-legacy-right p:last-child { margin-bottom: 0; }

        /* ---- Mission Section ---- */
        .about-mission {
            background: #F0EFED;
            padding: 80px 64px;
            text-align: center;
        }
        .about-mission .mission-label {
            font-size: 0.68rem;
            font-weight: 700;
            letter-spacing: 0.18em;
            text-transform: uppercase;
            color: var(--clr-muted);
            margin-bottom: 20px;
            display: block;
        }
        .about-mission h2 {
            font-family: var(--font-display);
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 48px;
            max-width: 500px;
            margin-left: auto;
            margin-right: auto;
        }
        .mission-cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            max-width: 1100px;
            margin: 0 auto;
        }
        .mission-card {
            background: var(--clr-white);
            padding: 32px 28px;
            border-radius: var(--radius);
            text-align: left;
        }
        .mission-card.dark {
            background: var(--clr-primary);
            color: var(--clr-white);
        }
        .mission-card-icon {
            font-size: 1.4rem;
            margin-bottom: 16px;
            display: block;
        }
        .mission-card h3 {
            font-family: var(--font-display);
            font-size: 1.1rem;
            font-weight: 700;
            margin-bottom: 12px;
        }
        .mission-card p {
            font-size: 0.82rem;
            line-height: 1.7;
            color: var(--clr-muted);
        }
        .mission-card.dark p { color: rgba(255,255,255,0.65); }

        @media (max-width: 768px) {
            .about-hero-content { padding: 0 24px 40px; }
            .about-legacy { grid-template-columns: 1fr; gap: 32px; padding: 48px 24px; }
            .about-mission { padding: 48px 24px; }
            .mission-cards { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<!-- Hero -->
<section class="about-hero">
    <div class="about-hero-bg"></div>
    <div class="about-hero-overlay"></div>
    <div class="about-hero-content">
        <h1>The Stage Is<br>Our World</h1>
    </div>
</section>

<!-- Legacy -->
<section>
    <div class="about-legacy">
        <div class="about-legacy-left">
            <span class="legacy-label">Our Legacy</span>
            <h2>Redefining the<br>Proscenium Arch.</h2>
        </div>
        <div class="about-legacy-right">
            <p>Absolute Theatre was founded on a singular premise: that the stage is not merely
               a platform for performance, but an architectural canvas for human emotion. For over
               three decades, we have stripped away the superfluous to present art in its most
               vital, uncompromising form.</p>
            <p>Our journey began in a converted warehouse, driven by a collective of artists who
               believed that true theatrical power lies in intentionality. Today, while our spaces
               have grown into monumental structures of stone and light, our philosophy remains
               anchored in the raw, visceral connection between actor and audience. We treat every
               production as an editorial statement — curated, rigorous, and profoundly resonant.</p>
        </div>
    </div>
</section>

<!-- Mission -->
<section class="about-mission">
    <span class="mission-label">Our Mission</span>
    <h2>Cultural Excellence in the Digital Age</h2>
    <div class="mission-cards">
        <div class="mission-card">
            <span class="mission-card-icon">⟁</span>
            <h3>Architectural Integrity</h3>
            <p>We believe the space dictates the art. Our venues are designed with rigorous
               geometry and deep contrast to frame narratives without distraction.</p>
        </div>
        <div class="mission-card dark">
            <span class="mission-card-icon">◈</span>
            <h3>The Digital Proscenium</h3>
            <p>Extending our physical stages into the digital realm. We curate online experiences
               with the same editorial precision as a printed program, ensuring the art breathes
               in every medium.</p>
        </div>
        <div class="mission-card">
            <span class="mission-card-icon">◎</span>
            <h3>Curated Repertoire</h3>
            <p>A meticulous selection of works that challenge convention. We do not merely
               entertain; we provoke, question, and elevate the cultural discourse.</p>
        </div>
        <div class="mission-card" style="grid-column: 1 / span 3;">
            <span class="mission-card-icon">⬡</span>
            <h3>Community Synthesis</h3>
            <p>Bridging the gap between the monumental and the intimate, fostering a demanding
               yet inclusive dialogue with our patrons.</p>
        </div>
    </div>
</section>

<%@ include file="footer.jsp" %>

</body>
</html>
