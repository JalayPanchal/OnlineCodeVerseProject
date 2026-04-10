<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<style>
/* ============================================
   JALAY THEME - SIDEBAR STYLES
   Dark Teal & Rose Gold Edition
   Premium Sidebar Design
============================================ */

/* ===== SIDEBAR BASE - Jalay Theme Background ===== */
.sidebar {
    background: linear-gradient(135deg, #faf6f0 0%, #f5f0e8 100%) !important;
    border-right: 1px solid rgba(212, 175, 122, 0.15);
    position: relative;
    overflow-x: hidden;
}

/* ===== SIDEBAR DECORATIVE ELEMENT ===== */
.sidebar::before {
    content: '';
    position: absolute;
    top: 0;
    right: 0;
    width: 4px;
    height: 100%;
    background: linear-gradient(180deg, var(--jalay-teal, #1a5f5f), var(--jalay-rose, #d4af7a), var(--jalay-teal, #1a5f5f));
    opacity: 0.6;
}

/* ===== REMOVE TEMPLATE DEFAULT BACKGROUND ===== */
.sidebar .nav .nav-item,
.sidebar .nav .nav-item.show,
.sidebar .collapse.show {
    background: transparent !important;
}

/* ===== MAIN LINKS - Jalay Theme Styling ===== */
.sidebar .nav .nav-item > .nav-link {
    color: var(--jalay-text-primary, #2c3e3e) !important;
    font-weight: 600;
    border-radius: 12px;
    margin: 6px 12px;
    padding: 12px 18px;
    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    position: relative;
    overflow: hidden;
}

/* ===== LINK HOVER EFFECT ===== */
.sidebar .nav .nav-item > .nav-link::before {
    content: '';
    position: absolute;
    top: 50%;
    left: 50%;
    width: 0;
    height: 0;
    border-radius: 50%;
    background: radial-gradient(circle, rgba(26, 95, 95, 0.1), transparent);
    transform: translate(-50%, -50%);
    transition: width 0.4s ease, height 0.4s ease;
}

.sidebar .nav .nav-item > .nav-link:hover::before {
    width: 200px;
    height: 200px;
}

/* ===== ICON COLOR - Jalay Teal ===== */
.sidebar .nav .nav-item > .nav-link i {
    color: var(--jalay-teal, #1a5f5f) !important;
    transition: all 0.3s ease;
    font-size: 1.1rem;
    margin-right: 12px;
}

/* ===== HOVER EFFECT ===== */
.sidebar .nav .nav-item > .nav-link:hover {
    background: linear-gradient(90deg, rgba(26, 95, 95, 0.08), rgba(212, 175, 122, 0.05)) !important;
    color: var(--jalay-teal, #1a5f5f) !important;
    transform: translateX(5px);
    border-radius: 12px;
}

/* ===== HOVER ICON - Rose Gold ===== */
.sidebar .nav .nav-item > .nav-link:hover i {
    color: var(--jalay-rose, #d4af7a) !important;
    transform: scale(1.05);
}

/* ===== ACTIVE MENU - Premium Gradient ===== */
.sidebar .nav .nav-item.active > .nav-link {
    background: linear-gradient(135deg, var(--jalay-teal, #1a5f5f) 0%, var(--jalay-teal-dark, #0e4545) 100%) !important;
    color: #ffffff !important;
    box-shadow: 0 6px 20px rgba(26, 95, 95, 0.3);
    transform: translateX(0);
    border-radius: 12px;
    position: relative;
}

/* ===== ACTIVE MENU GLOW EFFECT ===== */
.sidebar .nav .nav-item.active > .nav-link::after {
    content: '';
    position: absolute;
    left: 0;
    top: 50%;
    transform: translateY(-50%);
    width: 3px;
    height: 60%;
    background: var(--jalay-rose, #d4af7a);
    border-radius: 0 3px 3px 0;
}

/* ===== ACTIVE ICON ===== */
.sidebar .nav .nav-item.active > .nav-link i {
    color: var(--jalay-rose, #d4af7a) !important;
    filter: drop-shadow(0 0 2px rgba(212, 175, 122, 0.5));
}

/* ===== DROPDOWN OPEN STATE ===== */
.sidebar .nav-link[aria-expanded="true"] {
    background: linear-gradient(90deg, rgba(26, 95, 95, 0.1), rgba(212, 175, 122, 0.05)) !important;
    color: var(--jalay-teal, #1a5f5f) !important;
    border-radius: 12px;
    margin-bottom: 4px;
}

.sidebar .nav-link[aria-expanded="true"] i {
    color: var(--jalay-rose, #d4af7a) !important;
}

/* ===== DROPDOWN ARROW ROTATION ===== */
.sidebar .nav-link i.mdi-chevron-down,
.sidebar .nav-link i.fa-chevron-down {
    transition: transform 0.3s ease;
}

.sidebar .nav-link[aria-expanded="true"] i.mdi-chevron-down,
.sidebar .nav-link[aria-expanded="true"] i.fa-chevron-down {
    transform: rotate(180deg);
}

/* ===== SUBMENU CONTAINER ===== */
.sidebar .nav.sub-menu {
    background: transparent !important;
    padding-left: 28px;
    margin-left: 0;
    border: none !important;
    position: relative;
}

/* ===== SUBMENU CONTAINER - Decorative Line ===== */
.sidebar .nav.sub-menu::before {
    content: '';
    position: absolute;
    left: 12px;
    top: 8px;
    bottom: 8px;
    width: 1px;
    background: linear-gradient(180deg, var(--jalay-teal, #1a5f5f), var(--jalay-rose, #d4af7a));
    opacity: 0.3;
}

/* ===== SUBMENU LINKS ===== */
.sidebar .nav.sub-menu .nav-link {
    color: var(--jalay-text-secondary, #6b7c7c) !important;
    font-size: 0.85rem;
    font-weight: 500;
    padding: 8px 16px;
    border-radius: 10px;
    transition: all 0.25s ease;
    position: relative;
    margin: 2px 0;
}

/* ===== SUBMENU LINK BULLET ===== */
.sidebar .nav.sub-menu .nav-link::before {
    content: '•';
    position: absolute;
    left: -12px;
    color: var(--jalay-rose, #d4af7a);
    opacity: 0;
    transition: opacity 0.2s ease, left 0.2s ease;
}

/* ===== SUBMENU HOVER ===== */
.sidebar .nav.sub-menu .nav-link:hover {
    background: linear-gradient(90deg, rgba(26, 95, 95, 0.08), rgba(212, 175, 122, 0.04)) !important;
    color: var(--jalay-teal, #1a5f5f) !important;
    transform: translateX(4px);
}

.sidebar .nav.sub-menu .nav-link:hover::before {
    opacity: 1;
    left: -8px;
}

/* ===== SUBMENU ACTIVE ===== */
.sidebar .nav.sub-menu .nav-link.active {
    color: var(--jalay-teal, #1a5f5f) !important;
    font-weight: 700;
    background: linear-gradient(90deg, rgba(26, 95, 95, 0.12), rgba(212, 175, 122, 0.06)) !important;
    border-left: 2px solid var(--jalay-rose, #d4af7a);
    border-radius: 8px;
}

/* ===== SIDEBAR USER PROFILE SECTION (if exists) ===== */
.sidebar .user-profile {
    background: transparent !important;
    border-bottom: 1px solid rgba(212, 175, 122, 0.2);
    margin: 0 15px 20px 15px;
    padding-bottom: 15px;
}

.sidebar .user-profile .profile-name {
    color: var(--jalay-teal, #1a5f5f) !important;
    font-weight: 700;
}

.sidebar .user-profile .profile-email {
    color: var(--jalay-text-secondary, #6b7c7c) !important;
    font-size: 0.75rem;
}

/* ===== SIDEBAR FOOTER/DECORATION ===== */
.sidebar .sidebar-footer {
    position: absolute;
    bottom: 20px;
    left: 0;
    right: 0;
    text-align: center;
    font-size: 0.7rem;
    color: var(--jalay-text-muted, #a6b4b4);
    padding: 10px;
    border-top: 1px solid rgba(212, 175, 122, 0.15);
    margin: 0 20px;
}

/* ===== SCROLLBAR STYLING FOR SIDEBAR ===== */
.sidebar::-webkit-scrollbar {
    width: 4px;
}

.sidebar::-webkit-scrollbar-track {
    background: rgba(26, 95, 95, 0.05);
    border-radius: 4px;
}

.sidebar::-webkit-scrollbar-thumb {
    background: linear-gradient(135deg, var(--jalay-teal, #1a5f5f), var(--jalay-rose, #d4af7a));
    border-radius: 4px;
}

.sidebar::-webkit-scrollbar-thumb:hover {
    background: var(--jalay-rose, #d4af7a);
}

/* ===== RESPONSIVE SIDEBAR ===== */
@media (max-width: 992px) {
    .sidebar {
        background: linear-gradient(135deg, #faf6f0 0%, #f5f0e8 100%) !important;
    }
    
    .sidebar .nav .nav-item > .nav-link {
        margin: 4px 8px;
        padding: 10px 14px;
    }
    
    .sidebar .nav.sub-menu {
        padding-left: 20px;
    }
}

/* ===== DARK MODE SIDEBAR SUPPORT ===== */
body.dark-mode .sidebar,
body.jalay-dark-mode .sidebar {
    background: linear-gradient(135deg, #1a1a1a 0%, #1e1e1e 100%) !important;
    border-right-color: rgba(212, 175, 122, 0.1);
}

body.dark-mode .sidebar .nav .nav-item > .nav-link,
body.jalay-dark-mode .sidebar .nav .nav-item > .nav-link {
    color: #e0e0e0 !important;
}

body.dark-mode .sidebar .nav .nav-item > .nav-link i,
body.jalay-dark-mode .sidebar .nav .nav-item > .nav-link i {
    color: #3d8f8f !important;
}

body.dark-mode .sidebar .nav .nav-item.active > .nav-link,
body.jalay-dark-mode .sidebar .nav .nav-item.active > .nav-link {
    background: linear-gradient(135deg, #3d8f8f 0%, #2a6b6b 100%) !important;
}

body.dark-mode .sidebar .nav.sub-menu .nav-link,
body.jalay-dark-mode .sidebar .nav.sub-menu .nav-link {
    color: #b0b0b0 !important;
}

body.dark-mode .sidebar .nav.sub-menu .nav-link:hover,
body.jalay-dark-mode .sidebar .nav.sub-menu .nav-link:hover {
    color: #d4af7a !important;
}

/* ===== ANIMATION FOR SIDEBAR ITEMS ===== */
@keyframes sidebarFadeIn {
    from {
        opacity: 0;
        transform: translateX(-10px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

.sidebar .nav .nav-item {
    animation: sidebarFadeIn 0.3s ease forwards;
    animation-delay: calc(var(--item-index, 0) * 0.03s);
}

/* ===== JALAY THEME SIDEBAR LOGO/Brand ===== */
.sidebar .sidebar-brand {
    padding: 20px 20px 10px 20px;
    text-align: center;
    border-bottom: 1px solid rgba(212, 175, 122, 0.2);
    margin-bottom: 20px;
}

.sidebar .sidebar-brand .brand-logo {
    font-family: 'Cormorant Garamond', serif;
    font-size: 1.5rem;
    font-weight: 700;
    background: linear-gradient(135deg, var(--jalay-teal, #1a5f5f), var(--jalay-rose, #d4af7a));
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
}

.sidebar .sidebar-brand .brand-tagline {
    font-size: 0.65rem;
    color: var(--jalay-text-muted, #a6b4b4);
    letter-spacing: 2px;
}
</style>

<nav class="sidebar sidebar-offcanvas" id="sidebar">
	<ul class="nav">
		<li class="nav-item"><a class="nav-link" href="admin-dashboard">
				<i class="icon-grid menu-icon"></i> <span class="menu-title">Dashboard</span>
		</a></li>
		<li class="nav-item"><a class="nav-link"
			data-bs-toggle="collapse" href="#ui-basic" aria-expanded="false"
			aria-controls="ui-basic"> <i class="icon-layout menu-icon"></i> <span
				class="menu-title">Manage Users</span> <i class="menu-arrow"></i>
		</a>
			<div class="collapse" id="ui-basic">
				<ul class="nav flex-column sub-menu">
					<li class="nav-item"><a class="nav-link" href="newUserType">Add
							NewUser Type</a></li>
					<li class="nav-item"><a class="nav-link" href="listUserType">List
							NewUser Type</a></li>
					<li class="nav-item"><a class="nav-link" href="listUser">User
							List</a></li>
					<li class="nav-item"><a class="nav-link" href="newJudge">New 
							Judge</a></li>
					<li class="nav-item"><a class="nav-link" href="listJudge">List
							Judge</a></li>				
				</ul>
			</div></li>
		<li class="nav-item"><a class="nav-link"
			data-bs-toggle="collapse" href="#form-elements" aria-expanded="false"
			aria-controls="form-elements"> <i class="icon-columns menu-icon"></i>
				<span class="menu-title">Category</span> <i class="menu-arrow"></i>
		</a>
			<div class="collapse" id="form-elements">
				<ul class="nav flex-column sub-menu">
					<li class="nav-item"><a class="nav-link" href="newCategory">New
							Category</a></li>

					<li class="nav-item"><a class="nav-link" href="listCategory">List
							Category</a></li>
				</ul>
			</div></li>
		<li class="nav-item"><a class="nav-link"
			data-bs-toggle="collapse" href="#charts" aria-expanded="false"
			aria-controls="charts"> <i class="icon-bar-graph menu-icon"></i>
				<span class="menu-title">Hackathon</span> <i class="menu-arrow"></i>
		</a>
			<div class="collapse" id="charts">
				<ul class="nav flex-column sub-menu">
					<li class="nav-item"><a class="nav-link" href="newHackathon">New
							Hackathon</a></li>

					<li class="nav-item"><a class="nav-link" href="listHackathon">List
							Hackathon</a></li>
				</ul>
		<li class="nav-item"><a class="nav-link"
			data-bs-toggle="collapse" href="#auth" aria-expanded="false"
			aria-controls="auth"> <i class="icon-head menu-icon"></i> <span
				class="menu-title">User Pages</span> <i class="menu-arrow"></i>
		</a>
			<div class="collapse" id="auth">
				<ul class="nav flex-column sub-menu">
					<li class="nav-item"><a class="nav-link" href="login">
							Login </a></li>
					<li class="nav-item"><a class="nav-link" href="signup">
							Register </a></li>
				</ul>
			</div></li>
	</ul>
</nav>