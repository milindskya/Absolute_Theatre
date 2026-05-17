<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact | Absolute Theatre</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/footer.css">
    <style>
        body { background: var(--clr-bg); }

        .contact-page {
            max-width: 1100px;
            margin: 0 auto;
            padding: 80px 48px;
        }

        .contact-heading {
            font-family: var(--font-display);
            font-size: clamp(2.5rem, 6vw, 4.5rem);
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: -0.02em;
            margin-bottom: 16px;
            color: var(--clr-primary);
        }

        .contact-sub {
            font-size: 0.92rem;
            color: var(--clr-muted);
            line-height: 1.7;
            max-width: 440px;
            margin-bottom: 56px;
        }

        .contact-layout {
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 64px;
            align-items: start;
        }

        /* ---- Form ---- */
        .contact-form-section {}

        .contact-field-group {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 24px;
            margin-bottom: 24px;
        }

        .contact-field {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .contact-field label {
            font-size: 0.68rem;
            font-weight: 700;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            color: var(--clr-muted);
        }

        .contact-field input,
        .contact-field select,
        .contact-field textarea {
            width: 100%;
            padding: 12px 16px;
            border: 1px solid var(--clr-border);
            border-radius: var(--radius);
            font-family: var(--font-main);
            font-size: 0.9rem;
            color: var(--clr-text);
            background: var(--clr-white);
            outline: none;
            transition: border-color var(--transition);
        }

        .contact-field input:focus,
        .contact-field select:focus,
        .contact-field textarea:focus {
            border-color: var(--clr-primary);
        }

        .contact-field input::placeholder,
        .contact-field textarea::placeholder {
            color: #BBBBBB;
        }

        .contact-field textarea {
            resize: vertical;
            min-height: 140px;
        }

        .contact-field-full { margin-bottom: 24px; }

        .btn-send {
            background: var(--clr-primary);
            color: var(--clr-white);
            border: none;
            padding: 16px 36px;
            font-family: var(--font-main);
            font-size: 0.82rem;
            font-weight: 700;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            cursor: pointer;
            border-radius: var(--radius);
            transition: background var(--transition);
            margin-top: 8px;
        }
        .btn-send:hover { background: #333; }

        /* ---- Info Panel ---- */
        .contact-info {
            position: sticky;
            top: 24px;
        }

        .info-block {
            margin-bottom: 36px;
        }

        .info-block h3 {
            font-family: var(--font-display);
            font-size: 1.1rem;
            font-weight: 700;
            margin-bottom: 16px;
            color: var(--clr-primary);
        }

        .info-row {
            display: flex;
            align-items: flex-start;
            gap: 12px;
            margin-bottom: 10px;
            font-size: 0.88rem;
            color: var(--clr-muted);
            line-height: 1.5;
        }

        .info-row svg {
            flex-shrink: 0;
            margin-top: 2px;
            color: var(--clr-primary);
        }

        .hours-table {
            width: 100%;
            border-collapse: collapse;
        }

        .hours-table td {
            padding: 8px 0;
            font-size: 0.85rem;
            border-bottom: 1px solid var(--clr-border);
        }

        .hours-table td:last-child {
            text-align: right;
            color: var(--clr-muted);
        }

        .hours-table tr:last-child td { border-bottom: none; }

        /* ---- Success message ---- */
        .contact-success {
            background: #E8F5E9;
            color: #388E3C;
            border-left: 3px solid #388E3C;
            padding: 14px 18px;
            border-radius: var(--radius);
            font-size: 0.88rem;
            margin-bottom: 24px;
            display: none;
        }

        @media (max-width: 900px) {
            .contact-layout { grid-template-columns: 1fr; }
            .contact-info { position: static; }
            .contact-page { padding: 48px 24px; }
            .contact-field-group { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

<%@ include file="header.jsp" %>

<div class="contact-page">
    <h1 class="contact-heading">Get In Touch</h1>
    <p class="contact-sub">Whether you have a question about an upcoming performance,
       need assistance with ticketing, our box office team is here to assist you.</p>

    <div class="contact-layout">

        <!-- Form -->
        <div class="contact-form-section">
            <div class="contact-success" id="contactSuccess">
                Your message has been sent! We'll get back to you shortly.
            </div>

            <form id="contactForm" onsubmit="handleContact(event)">
                <div class="contact-field-group">
                    <div class="contact-field">
                        <label>Name</label>
                        <input type="text" id="cName" placeholder="Your full name" required>
                    </div>
                    <div class="contact-field">
                        <label>Email</label>
                        <input type="email" id="cEmail" placeholder="your.email@example.com" required>
                    </div>
                </div>

                <div class="contact-field contact-field-full">
                    <label>Subject</label>
                    <select id="cSubject" required>
                        <option value="">Select an inquiry type</option>
                        <option value="booking">Booking Inquiry</option>
                        <option value="ticketing">Ticketing Support</option>
                        <option value="general">General Question</option>
                        <option value="feedback">Feedback</option>
                        <option value="other">Other</option>
                    </select>
                </div>

                <div class="contact-field contact-field-full">
                    <label>Message</label>
                    <textarea id="cMessage"
                              placeholder="How can we assist you today?" required></textarea>
                </div>

                <button type="submit" class="btn-send">Send Message</button>
            </form>
        </div>

        <!-- Info Panel -->
        <div class="contact-info">
            <div class="info-block">
                <h3>Box Office</h3>
                <div class="info-row">
                    <svg width="16" height="16" fill="none" stroke="currentColor"
                         stroke-width="2" viewBox="0 0 24 24">
                        <path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/>
                        <circle cx="12" cy="10" r="3"/>
                    </svg>
                    <span>Absolute Theatre<br>Main Hall, Kathmandu<br>Nepal</span>
                </div>
            </div>

            <div class="info-block">
                <h3>Direct Lines</h3>
                <div class="info-row">
                    <svg width="16" height="16" fill="none" stroke="currentColor"
                         stroke-width="2" viewBox="0 0 24 24">
                        <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07
                                 A19.5 19.5 0 0 1 4.69 12 19.79 19.79 0 0 1 1.61 3.43
                                 20 20 0 0 1 3.59 1.27a2 2 0 0 1 2 .56l3 3a2 2 0 0 1 .56 1.91
                                 A12.81 12.81 0 0 1 9 9a1 1 0 0 0 .21 1.06l1.57 1.57a1 1 0 0 0 1.06.21
                                 c.72-.26 1.43-.57 2.12-.93a2 2 0 0 1 1.91.56l3 3a2 2 0 0 1 .13 2z"/>
                    </svg>
                    <span>+977 01-XXXXXXX</span>
                </div>
                <div class="info-row">
                    <svg width="16" height="16" fill="none" stroke="currentColor"
                         stroke-width="2" viewBox="0 0 24 24">
                        <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"/>
                        <polyline points="22,6 12,13 2,6"/>
                    </svg>
                    <span>boxoffice@absolutetheatre.com</span>
                </div>
            </div>

            <div class="info-block">
                <h3>Opening Hours</h3>
                <table class="hours-table">
                    <tr>
                        <td>Monday – Friday</td>
                        <td>9:00 AM – 5:00 PM</td>
                    </tr>
                    <tr>
                        <td>Saturday</td>
                        <td>10:00 AM – 4:00 PM</td>
                    </tr>
                    <tr>
                        <td>Sunday &amp; Holidays</td>
                        <td>Closed (Performance Days Open)</td>
                    </tr>
                </table>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>

<script>
    function handleContact(e) {
        e.preventDefault();
        // Show success message (form is static — no backend for contact)
        document.getElementById('contactSuccess').style.display = 'block';
        document.getElementById('contactForm').reset();
        window.scrollTo({ top: 0, behavior: 'smooth' });
    }
</script>

</body>
</html>
