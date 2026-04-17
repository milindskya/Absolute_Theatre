<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ page import="com.absolutetheatre.model.User" %>
<%
    User currentUser = (User) session.getAttribute("loggedUser");
%>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/header.css">

<header class="site-header" id="siteHeader">
    <div class="header-left">
        <a href="${pageContext.request.contextPath}/" class="site-logo">Absolute Theatre</a>
        <ul class="header-nav">
            <li><a href="${pageContext.request.contextPath}/shows">What's On</a></li>
            <li><a href="${pageContext.request.contextPath}/about">Visit</a></li>
        </ul>
    </div>

    <div class="header-right">
        <!-- Search -->
        <div class="header-search">
            <svg width="14" height="14" fill="none" stroke="currentColor" stroke-width="2"
                 viewBox="0 0 24 24" style="color:rgba(255,255,255,0.6)">
                <circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/>
            </svg>
            <input type="text" placeholder="Search">
        </div>

        <% if (currentUser != null) { %>
            <!-- Logged in: show account icon linking to dashboard -->
            <a href="${pageContext.request.contextPath}/dashboard" class="header-icon-btn" title="My Account">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                    <circle cx="12" cy="7" r="4"/>
                </svg>
            </a>
        <% } else { %>
            <!-- Not logged in: open auth panel -->
            <button class="header-icon-btn" id="openAuthBtn" title="Account">
                <svg width="20" height="20" fill="none" stroke="currentColor" stroke-width="1.8" viewBox="0 0 24 24">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
                    <circle cx="12" cy="7" r="4"/>
                </svg>
            </button>
        <% } %>

        <!-- Hamburger -->
        <button class="header-menu-btn" aria-label="Menu">
            <span></span><span></span><span></span>
        </button>
    </div>
</header>

<script>
    // Scroll effect on header
    window.addEventListener('scroll', function() {
        const header = document.getElementById('siteHeader');
        if (window.scrollY > 40) {
            header.classList.add('scrolled');
        } else {
            header.classList.remove('scrolled');
        }
    });
</script>