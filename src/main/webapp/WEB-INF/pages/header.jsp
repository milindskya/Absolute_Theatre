<%@ page pageEncoding="UTF-8" %>
<%@ page import="com.absolutetheatre.model.User" %>
<%
    User currentUser = (User)(session != null ? session.getAttribute("loggedUser") : null);

    // Capture messages before they're consumed
    String authError    = (String) request.getAttribute("error");
    String authType     = (String) request.getAttribute("authType");
    boolean registered  = (request.getParameter("registered") != null);
%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/auth.css">

<header class="site-header" id="siteHeader">
    <div class="header-left">
        <a href="${pageContext.request.contextPath}/" class="site-logo">Absolute Theatre</a>
        <ul class="header-nav">
            <li><a href="${pageContext.request.contextPath}/shows">What's On</a></li>
            <li><a href="${pageContext.request.contextPath}/shows">Visit</a></li>
        </ul>
    </div>
    <div class="header-right">
        <form action="${pageContext.request.contextPath}/shows" method="get"
		      style="display:flex;align-items:center;">
		    <div class="header-search">
		        <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2"
		             viewBox="0 0 24 24" style="color:rgba(255,255,255,0.6)">
		            <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
		        </svg>
		        <input type="text" name="search" placeholder="Search shows..."
		               autocomplete="off" id="headerSearch">
		    </div>
		</form>

        <!-- Person icon — always visible, opens panel -->
        <button class="header-icon-btn" id="openAuthBtn" title="Account">
            <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24">
                <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                <circle cx="12" cy="7" r="4"/>
            </svg>
        </button>

        <button class="header-menu-btn" aria-label="Menu">
            <span></span><span></span><span></span>
        </button>
    </div>
</header>

<!-- Overlay -->
<div class="overlay" id="overlay"></div>

<!-- ====== AUTH / ACCOUNT OFF-CANVAS PANEL ====== -->
<div class="auth-panel" id="authPanel">
    <div class="auth-panel-header">
        <span class="auth-panel-brand">Absolute Theatre</span>
        <button class="auth-close-btn" id="closeAuthBtn">&times;</button>
    </div>

    <% if (currentUser != null) { %>
        <!-- ====== LOGGED IN VIEW ====== -->
        <div style="padding-top:8px;">
            <p style="font-size:0.72rem;font-weight:600;letter-spacing:0.12em;
                      text-transform:uppercase;color:var(--clr-muted);margin-bottom:8px;">
                Welcome back
            </p>
            <h2 style="font-family:var(--font-display);font-size:1.8rem;
                       font-weight:700;margin-bottom:32px;color:var(--clr-primary);">
                <%= currentUser.getFullName() %>
            </h2>
            <div style="display:flex;flex-direction:column;gap:12px;">
                <a href="${pageContext.request.contextPath}/dashboard"
                   class="btn btn-primary btn-full">My Dashboard</a>
                <a href="${pageContext.request.contextPath}/shows"
                   class="btn btn-outline btn-full">Browse Shows</a>
            </div>
            <div style="margin-top:40px;padding-top:24px;border-top:1px solid var(--clr-border);">
                <p style="font-size:0.82rem;color:var(--clr-muted);margin-bottom:4px;">Signed in as</p>
                <p style="font-size:0.88rem;font-weight:500;margin-bottom:20px;color:var(--clr-text);">
                    <%= currentUser.getEmail() %>
                </p>
                <a href="${pageContext.request.contextPath}/logout"
                   style="font-size:0.8rem;font-weight:600;text-decoration:underline;color:var(--clr-muted);">
                    Sign Out
                </a>
            </div>
        </div>

    <% } else { %>
        <!-- ====== LOGGED OUT VIEW ====== -->
        <div class="auth-tabs">
            <button class="auth-tab active" data-tab="account">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                    <circle cx="12" cy="7" r="4"/>
                </svg>
                Account
            </button>
            <button class="auth-tab" data-tab="signin">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/>
                    <polyline points="10 17 15 12 10 7"/>
                    <line x1="15" y1="12" x2="3" y2="12"/>
                </svg>
                Sign In
            </button>
            <button class="auth-tab" data-tab="register">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/>
                    <circle cx="9" cy="7" r="4"/>
                    <line x1="19" y1="8" x2="19" y2="14"/>
                    <line x1="22" y1="11" x2="16" y2="11"/>
                </svg>
                Register
            </button>
        </div>

        <!-- ACCOUNT PANE -->
        <div class="auth-pane active" id="pane-account">
            <h2 class="auth-panel-title">Your Account</h2>
            <p class="auth-panel-subtitle">Book your next extraordinary experience with us.</p>
            <div class="auth-account-actions">
                <button class="btn btn-primary btn-full" onclick="switchTab('signin')">Sign in</button>
            </div>
            <div class="auth-new-account">
                New to the House?
                <a href="#" onclick="switchTab('register'); return false;">Create an account</a>
            </div>
        </div>

        <!-- SIGN IN PANE -->
        <div class="auth-pane" id="pane-signin">
            <h2 class="auth-panel-title">The Digital Proscenium</h2>
            <p class="auth-panel-subtitle">Sign in to your account to book shows and manage your experience.</p>

            <%-- Show error only when authType is login --%>
            <% if (authError != null && !"register".equals(authType)) { %>
                <div class="alert alert-error" style="margin-bottom:16px;">
                    <%= authError %>
                </div>
            <% } %>

            <%-- Show success message after registration --%>
            <% if (registered) { %>
                <div class="alert alert-success" style="margin-bottom:16px;">
                    Account created successfully! Please sign in below.
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/login" method="post"
                  onsubmit="return validateLoginForm()">
                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" id="loginEmail"
                           placeholder="email@example.com" required
                           value="<%= request.getParameter("email") != null ? request.getParameter("email") : "" %>">
                    <span class="field-hint" id="loginEmailHint"></span>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <div class="input-with-icon">
                        <input type="password" name="password" id="loginPw"
                               placeholder="Min. 8 characters" required>
                        <button type="button" class="toggle-pw" onclick="togglePw('loginPw')">
                            <svg width="18" height="18" fill="none" stroke="currentColor"
                                 stroke-width="2" viewBox="0 0 24 24">
                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                <circle cx="12" cy="12" r="3"/>
                            </svg>
                        </button>
                    </div>
                    <span class="field-hint" id="loginPwHint"></span>
                </div>
                <button type="submit" class="btn btn-primary btn-full">Sign In &rarr;</button>
            </form>

            <div class="auth-new-account">
                New to the House?
                <a href="#" 
				   style="display:block;font-size:0.78rem;color:var(--clr-muted);text-decoration:underline;
				          margin:16px 0 8px;text-align:right;transition:color 0.2s;"
				   onmouseover="this.style.color='var(--clr-primary)'"
				   onmouseout="this.style.color='var(--clr-muted)'"
				   onclick="showForgotPassword(); return false;">
				    Forgotten your password?
				</a>
				
				<div id="forgotPasswordMsg" 
				     style="display:none;background:#E8F5E9;color:#388E3C;border-left:3px solid #388E3C;
				            padding:12px 14px;border-radius:var(--radius);font-size:0.82rem;margin-bottom:16px;">
				    Password reset is coming soon. Please contact us at 
				    <strong>boxoffice@absolutetheatre.com</strong> for assistance.
				</div>
				
				<div class="auth-new-account">
				    New to the House?
				    <a href="#" onclick="switchTab('register'); return false;">Create an account</a>
				</div>
            </div>
        </div>

        <!-- REGISTER PANE -->
        <div class="auth-pane" id="pane-register">
            <h2 class="auth-panel-title">It's nice<br>to meet you</h2>
            <p class="auth-panel-subtitle">Enter your details below to create an account.</p>

            <%-- Show error only when authType is register --%>
            <% if (authError != null && "register".equals(authType)) { %>
                <div class="alert alert-error" style="margin-bottom:16px;">
                    <%= authError %>
                </div>
            <% } %>

            <form action="${pageContext.request.contextPath}/register" method="post"
                  onsubmit="return validateRegisterForm()">
                <div class="form-row">
                    <div class="form-group">
                        <label>First Name <span style="color:var(--clr-error)">*</span></label>
                        <input type="text" name="firstName" id="regFName"
                               placeholder="e.g. Sebastian" required>
                        <span class="field-hint" id="fNameHint"></span>
                    </div>
                    <div class="form-group">
                        <label>Last Name <span style="color:var(--clr-error)">*</span></label>
                        <input type="text" name="lastName" id="regLName"
                               placeholder="e.g. Sterling" required>
                        <span class="field-hint" id="lNameHint"></span>
                    </div>
                </div>
                <div class="form-group">
                    <label>Email Address <span style="color:var(--clr-error)">*</span></label>
                    <input type="email" name="email" id="regEmail"
                           placeholder="name@domain.com" required>
                    <span class="field-hint" id="emailHint"></span>
                </div>
                <div class="form-group">
                    <label>Phone Number <span style="color:var(--clr-error)">*</span></label>
                    <input type="tel" name="phone" id="regPhone"
                           placeholder="+977 98XXXXXXXX" required>
                    <span class="field-hint" id="phoneHint"></span>
                </div>
                <div class="form-group">
                    <label>Password <span style="color:var(--clr-error)">*</span></label>
                    <div class="input-with-icon">
                        <input type="password" name="password" id="regPw"
                               placeholder="Min. 8 chars with a number" required>
                        <button type="button" class="toggle-pw" onclick="togglePw('regPw')">
                            <svg width="18" height="18" fill="none" stroke="currentColor"
                                 stroke-width="2" viewBox="0 0 24 24">
                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                <circle cx="12" cy="12" r="3"/>
                            </svg>
                        </button>
                    </div>
                    <span class="field-hint" id="pwHint"></span>
                </div>
                <div class="form-group">
                    <label>Confirm Password <span style="color:var(--clr-error)">*</span></label>
                    <div class="input-with-icon">
                        <input type="password" name="confirmPassword" id="regConfirmPw"
                               placeholder="Repeat your password" required>
                        <button type="button" class="toggle-pw" onclick="togglePw('regConfirmPw')">
                            <svg width="18" height="18" fill="none" stroke="currentColor"
                                 stroke-width="2" viewBox="0 0 24 24">
                                <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                                <circle cx="12" cy="12" r="3"/>
                            </svg>
                        </button>
                    </div>
                    <span class="field-hint" id="confirmPwHint"></span>
                </div>

                <div class="auth-checkbox">
                    <input type="checkbox" id="newsletter">
                    <label for="newsletter">Yes, I would like to receive the Absolute Theatre
                        newsletter, exclusive pre-sale access, and updates on upcoming performances.</label>
                </div>

                <button type="submit" class="btn btn-primary btn-full">Create Account</button>
                <div class="auth-divider">or</div>
                <p style="text-align:center;font-size:0.85rem;">
                    Already have an account?
                    <a href="#" onclick="switchTab('signin');return false;"
                       style="font-weight:600;text-decoration:underline;">Sign In</a>
                </p>
                <p class="auth-footer-note">
                    By creating an account, you agree to our
                    <a href="#">Terms of Service</a> and <a href="#">Privacy Policy</a>.
                </p>
            </form>
        </div>
    <% } %>
</div>

<style>
.field-hint {
    display: block;
    font-size: 0.75rem;
    margin-top: 4px;
    min-height: 16px;
    transition: color 0.2s;
}
.field-hint.error { color: var(--clr-error); }
.field-hint.ok    { color: #388E3C; }
</style>

<script>
    // ---- Panel open/close ----
    const authPanel = document.getElementById('authPanel');
    const overlay   = document.getElementById('overlay');
    const openBtn   = document.getElementById('openAuthBtn');
    const closeBtn  = document.getElementById('closeAuthBtn');

    openBtn.addEventListener('click', function() {
        authPanel.classList.add('open');
        overlay.classList.add('active');
        document.body.style.overflow = 'hidden';
    });

    closeBtn.addEventListener('click', closePanel);
    overlay.addEventListener('click', closePanel);

    function closePanel() {
        authPanel.classList.remove('open');
        overlay.classList.remove('active');
        document.body.style.overflow = '';
    }

    function switchTab(tabName) {
        document.querySelectorAll('.auth-tab').forEach(t => t.classList.remove('active'));
        document.querySelectorAll('.auth-pane').forEach(p => p.classList.remove('active'));
        var tab  = document.querySelector('[data-tab="' + tabName + '"]');
        var pane = document.getElementById('pane-' + tabName);
        if (tab)  tab.classList.add('active');
        if (pane) pane.classList.add('active');
        if (!authPanel.classList.contains('open')) {
            authPanel.classList.add('open');
            overlay.classList.add('active');
            document.body.style.overflow = 'hidden';
        }
    }

    document.querySelectorAll('.auth-tab').forEach(function(tab) {
        tab.addEventListener('click', function() { switchTab(this.dataset.tab); });
    });

    function togglePw(inputId) {
        var input = document.getElementById(inputId);
        if (input) input.type = input.type === 'password' ? 'text' : 'password';
    }

    // ---- Scroll effect ----
    window.addEventListener('scroll', function() {
        var header = document.getElementById('siteHeader');
        if (header) {
            if (window.scrollY > 40) header.classList.add('scrolled');
            else header.classList.remove('scrolled');
        }
    });

    // ---- Auto-open panel based on server state ----
    <%
        boolean hasError    = (authError != null);
        boolean isRegister  = "register".equals(authType);
        boolean isLogin     = "login".equals(authType) || (!isRegister && hasError);
    %>
    window.addEventListener('load', function() {
        <% if (registered) { %>
            switchTab('signin');
        <% } else if (isRegister) { %>
            switchTab('register');
        <% } else if (isLogin && hasError) { %>
            switchTab('signin');
        <% } %>
    });

    // ---- Client-side login validation ----
    function validateLoginForm() {
        var email = document.getElementById('loginEmail').value.trim();
        var pw    = document.getElementById('loginPw').value.trim();
        var emailHint = document.getElementById('loginEmailHint');
        var pwHint    = document.getElementById('loginPwHint');
        var valid = true;

        if (!email) {
            emailHint.textContent = 'Email address is required.';
            emailHint.className = 'field-hint error';
            valid = false;
        } else if (!/^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$/.test(email)) {
            emailHint.textContent = 'Please enter a valid email (e.g. name@example.com).';
            emailHint.className = 'field-hint error';
            valid = false;
        } else {
            emailHint.textContent = '';
            emailHint.className = 'field-hint';
        }

        if (!pw) {
            pwHint.textContent = 'Password is required.';
            pwHint.className = 'field-hint error';
            valid = false;
        } else {
            pwHint.textContent = '';
            pwHint.className = 'field-hint';
        }

        return valid;
    }

    // ---- Client-side register validation ----
    function validateRegisterForm() {
        var fName   = document.getElementById('regFName').value.trim();
        var lName   = document.getElementById('regLName').value.trim();
        var email   = document.getElementById('regEmail').value.trim();
        var phone   = document.getElementById('regPhone').value.trim();
        var pw      = document.getElementById('regPw').value.trim();
        var confirm = document.getElementById('regConfirmPw').value.trim();
        var valid   = true;

        function setHint(id, msg, isError) {
            var el = document.getElementById(id);
            el.textContent = msg;
            el.className = 'field-hint ' + (isError ? 'error' : 'ok');
        }

        if (!fName) {
            setHint('fNameHint', 'First name is required.', true); valid = false;
        } else if (!/^[a-zA-Z]+$/.test(fName)) {
            setHint('fNameHint', 'Letters only — no numbers or special characters.', true); valid = false;
        } else {
            setHint('fNameHint', '✓', false);
        }

        if (!lName) {
            setHint('lNameHint', 'Last name is required.', true); valid = false;
        } else if (!/^[a-zA-Z]+$/.test(lName)) {
            setHint('lNameHint', 'Letters only — no numbers or special characters.', true); valid = false;
        } else {
            setHint('lNameHint', '✓', false);
        }

        if (!email) {
            setHint('emailHint', 'Email is required.', true); valid = false;
        } else if (!/^[\w.-]+@[\w.-]+\.[a-zA-Z]{2,}$/.test(email)) {
            setHint('emailHint', 'Please enter a valid email address.', true); valid = false;
        } else {
            setHint('emailHint', '✓', false);
        }

        if (!phone) {
            setHint('phoneHint', 'Phone number is required.', true); valid = false;
        } else if (!/^[+]?[0-9]{7,15}$/.test(phone)) {
            setHint('phoneHint', 'Enter a valid phone number (digits only).', true); valid = false;
        } else {
            setHint('phoneHint', '✓', false);
        }

        if (!pw) {
            setHint('pwHint', 'Password is required.', true); valid = false;
        } else if (pw.length < 8) {
            setHint('pwHint', 'Password must be at least 8 characters.', true); valid = false;
        } else if (!/[A-Za-z]/.test(pw) || !/[0-9]/.test(pw)) {
            setHint('pwHint', 'Password must contain at least one letter and one number.', true); valid = false;
        } else {
            setHint('pwHint', '✓ Strong password', false);
        }

        if (!confirm) {
            setHint('confirmPwHint', 'Please confirm your password.', true); valid = false;
        } else if (pw !== confirm) {
            setHint('confirmPwHint', 'Passwords do not match.', true); valid = false;
        } else {
            setHint('confirmPwHint', '✓ Passwords match', false);
        }

        return valid;
    }
    
 	// ---- Forgot Password ----
    function showForgotPassword() {
        var msg = document.getElementById('forgotPasswordMsg');
        if (msg) {
            msg.style.display = msg.style.display === 'none' ? 'block' : 'none';
        }
    }

    // ---- Live field hints ----
    var regPw = document.getElementById('regPw');
    var confirmPw = document.getElementById('regConfirmPw');

    if (regPw) {
        regPw.addEventListener('input', function() {
            var val = this.value;
            var hint = document.getElementById('pwHint');
            if (!val) {
                hint.textContent = ''; hint.className = 'field-hint';
            } else if (val.length < 8) {
                hint.textContent = 'Too short — need at least 8 characters.';
                hint.className = 'field-hint error';
            } else if (!/[A-Za-z]/.test(val) || !/[0-9]/.test(val)) {
                hint.textContent = 'Add at least one number.';
                hint.className = 'field-hint error';
            } else {
                hint.textContent = '✓ Strong password';
                hint.className = 'field-hint ok';
            }
        });
    }

    if (confirmPw) {
        confirmPw.addEventListener('input', function() {
            var pw   = document.getElementById('regPw').value;
            var hint = document.getElementById('confirmPwHint');
            if (!this.value) {
                hint.textContent = ''; hint.className = 'field-hint';
            } else if (this.value !== pw) {
                hint.textContent = 'Passwords do not match.';
                hint.className = 'field-hint error';
            } else {
                hint.textContent = '✓ Passwords match';
                hint.className = 'field-hint ok';
            }
        });
    }
</script>
