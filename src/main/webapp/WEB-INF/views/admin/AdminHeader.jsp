<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<style>

/* ============================================
   JALAY THEME - HEADER/NAVBAR STYLES
   Dark Teal & Rose Gold Edition
   Premium Header Design for CodeVerse
============================================ */

/* ===== JALAY THEME VARIABLES ===== */
:root {
    --jalay-teal: #1a5f5f;
    --jalay-teal-dark: #0e4545;
    --jalay-teal-light: #2a7f7f;
    --jalay-rose: #d4af7a;
    --jalay-rose-dark: #c49a6c;
    --jalay-rose-light: #e8cfa6;
    --jalay-bg-light: #faf6f0;
    --jalay-bg-dark: #1a1a1a;
    --jalay-text-primary: #2c3e3e;
    --jalay-text-secondary: #6b7c7c;
}

/* ===== CODEVERSE LOGO - JALAY THEME ===== */
.logo-container {
    display: flex;
    align-items: center;
    gap: 12px;
    height: 60px;
    position: relative;
}

/* Animated Logo Icon */
.logo-icon {
    width: 36px;
    height: 36px;
    border-radius: 10px;
    background: linear-gradient(135deg, var(--jalay-teal, #1a5f5f), var(--jalay-teal-dark, #0e4545));
    background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' viewBox='0 0 24 24' fill='none' stroke='%23d4af7a' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpolyline points='13 2 3 14 12 14 11 22 21 10 12 10 13 2'/%3E%3C/svg%3E");
    background-repeat: no-repeat;
    background-position: center;
    background-size: 16px;
    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    box-shadow: 0 2px 8px rgba(26, 95, 95, 0.25);
    position: relative;
    overflow: hidden;
}

/* Logo Icon Glow Effect */
.logo-icon::before {
    content: '';
    position: absolute;
    top: -50%;
    left: -50%;
    width: 200%;
    height: 200%;
    background: radial-gradient(circle, rgba(212, 175, 122, 0.2), transparent);
    opacity: 0;
    transition: opacity 0.3s ease;
}

.logo-icon:hover::before {
    opacity: 1;
}

.logo-icon:hover {
    transform: scale(1.05) rotate(5deg);
    box-shadow: 0 4px 12px rgba(26, 95, 95, 0.35);
}

/* Logo Text - Jalay Theme Gradient */
.logo-main {
    font-family: 'Cormorant Garamond', serif;
    font-size: 1.3rem;
    font-weight: 700;
    letter-spacing: -0.3px;
    background: linear-gradient(135deg, var(--jalay-teal, #1a5f5f) 30%, var(--jalay-rose, #d4af7a) 70%);
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
    position: relative;
    transition: all 0.3s ease;
}

.logo-main::after {
    content: '';
    position: absolute;
    bottom: -4px;
    left: 0;
    width: 0;
    height: 2px;
    background: linear-gradient(90deg, var(--jalay-teal, #1a5f5f), var(--jalay-rose, #d4af7a));
    transition: width 0.3s ease;
}

.logo-container:hover .logo-main::after {
    width: 100%;
}

/* Hide old logo image */
.navbar-brand.brand-logo img {
    display: none;
}

/* ===== JALAY THEME NAVBAR BACKGROUND ===== */
.navbar {
    background: linear-gradient(135deg, var(--jalay-bg-light, #faf6f0) 0%, #f5f0e8 100%) !important;
    border-bottom: 1px solid rgba(212, 175, 122, 0.2);
    box-shadow: 0 2px 12px rgba(0, 0, 0, 0.03);
    backdrop-filter: blur(0px);
}

/* Left logo section */
.navbar-brand-wrapper {
    background: linear-gradient(135deg, var(--jalay-bg-light, #faf6f0) 0%, #f5f0e8 100%) !important;
    border-right: 1px solid rgba(212, 175, 122, 0.15);
}

/* Right navbar section */
.navbar-menu-wrapper {
    background: linear-gradient(135deg, var(--jalay-bg-light, #faf6f0) 0%, #f5f0e8 100%) !important;
}

/* ===== PROFILE IMAGE - JALAY THEME STYLING ===== */
.nav-item.nav-profile {
    display: flex;
    align-items: center;
    height: 60px;
    position: relative;
}

.nav-item.nav-profile .nav-link {
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 0 6px;
    position: relative;
}

.nav-item.nav-profile .nav-link::before {
    content: '';
    position: absolute;
    inset: -4px;
    border-radius: 50%;
    background: linear-gradient(135deg, var(--jalay-teal, #1a5f5f), var(--jalay-rose, #d4af7a));
    opacity: 0;
    transition: opacity 0.3s ease;
    z-index: 0;
}

.nav-item.nav-profile .nav-link:hover::before {
    opacity: 0.3;
}

.nav-item.nav-profile .nav-link img {
    width: 36px;
    height: 36px;
    border-radius: 50%;
    object-fit: cover;
    border: 2px solid var(--jalay-rose, #d4af7a);
    box-shadow: 0 2px 8px rgba(26, 95, 95, 0.15);
    transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
    position: relative;
    z-index: 1;
}

.nav-item.nav-profile .nav-link img:hover {
    transform: scale(1.08);
    border-color: var(--jalay-teal, #1a5f5f);
    box-shadow: 0 4px 12px rgba(26, 95, 95, 0.25);
}

/* Profile Dropdown Alignment */
.nav-item.nav-profile .dropdown-menu {
    right: 0;
    left: auto;
    margin-top: 12px;
    border-radius: 16px;
    background: var(--jalay-surface, #ffffff);
    border: 1px solid rgba(212, 175, 122, 0.2);
    box-shadow: 0 8px 24px rgba(0, 0, 0, 0.08);
    padding: 8px 0;
    min-width: 220px;
    backdrop-filter: blur(10px);
}

/* Profile Dropdown Arrow */
.nav-item.nav-profile .dropdown-menu::before {
    content: '';
    position: absolute;
    top: -6px;
    right: 15px;
    width: 12px;
    height: 12px;
    background: var(--jalay-surface, #ffffff);
    border-left: 1px solid rgba(212, 175, 122, 0.2);
    border-top: 1px solid rgba(212, 175, 122, 0.2);
    transform: rotate(45deg);
}

/* ===== NAVBAR ICONS - JALAY THEME ===== */
.navbar .nav-link {
    position: relative;
    transition: all 0.3s ease;
}

.navbar .nav-link i {
    color: var(--jalay-teal, #1a5f5f) !important;
    font-size: 1.2rem;
    transition: all 0.3s ease;
}

/* Icon Hover Effect */
.navbar .nav-link:hover i {
    color: var(--jalay-rose, #d4af7a) !important;
    transform: scale(1.1);
}

/* Icon Active/Pressed Effect */
.navbar .nav-link:active i {
    transform: scale(0.95);
}

/* ===== NOTIFICATION BADGE - JALAY THEME ===== */
.count {
    background: linear-gradient(135deg, var(--jalay-rose, #d4af7a), var(--jalay-rose-dark, #c49a6c)) !important;
    color: var(--jalay-teal-dark, #0e4545) !important;
    font-weight: 700;
    font-size: 0.65rem;
    padding: 2px 6px;
    border-radius: 30px;
    box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
    animation: jalayPulse 2s infinite;
}

/* Notification Badge Pulse Animation */
@keyframes jalayPulse {
    0% {
        box-shadow: 0 0 0 0 rgba(212, 175, 122, 0.4);
    }
    70% {
        box-shadow: 0 0 0 6px rgba(212, 175, 122, 0);
    }
    100% {
        box-shadow: 0 0 0 0 rgba(212, 175, 122, 0);
    }
}

/* ===== DROPDOWN ITEMS - JALAY THEME ===== */
.dropdown-item {
    font-family: 'Plus Jakarta Sans', sans-serif;
    font-size: 0.85rem;
    padding: 10px 20px;
    color: var(--jalay-text-primary, #2c3e3e);
    transition: all 0.25s ease;
    position: relative;
}

.dropdown-item i {
    color: var(--jalay-teal, #1a5f5f) !important;
    margin-right: 10px;
    font-size: 0.9rem;
    transition: all 0.25s ease;
}

.dropdown-item:hover {
    background: linear-gradient(90deg, rgba(26, 95, 95, 0.08), rgba(212, 175, 122, 0.04)) !important;
    color: var(--jalay-teal, #1a5f5f) !important;
    transform: translateX(4px);
}

.dropdown-item:hover i {
    color: var(--jalay-rose, #d4af7a) !important;
    transform: scale(1.1);
}

/* Dropdown Divider */
.dropdown-divider {
    border-top-color: rgba(212, 175, 122, 0.2);
    margin: 6px 0;
}

/* ===== SEARCH BAR - JALAY THEME (if exists) ===== */
.navbar .search-form {
    position: relative;
}

.navbar .search-form input {
    background: rgba(26, 95, 95, 0.05);
    border: 1px solid rgba(212, 175, 122, 0.2);
    border-radius: 40px;
    padding: 8px 16px 8px 38px;
    font-size: 0.85rem;
    color: var(--jalay-text-primary, #2c3e3e);
    transition: all 0.3s ease;
}

.navbar .search-form input:focus {
    background: rgba(26, 95, 95, 0.08);
    border-color: var(--jalay-rose, #d4af7a);
    box-shadow: 0 0 0 3px rgba(212, 175, 122, 0.1);
    outline: none;
}

.navbar .search-form i {
    position: absolute;
    left: 14px;
    top: 50%;
    transform: translateY(-50%);
    color: var(--jalay-teal, #1a5f5f) !important;
    font-size: 0.9rem;
}

/* ===== HAMBURGER MENU BUTTON ===== */
.navbar .navbar-toggler {
    border: none;
    background: transparent;
}

.navbar .navbar-toggler i {
    color: var(--jalay-teal, #1a5f5f) !important;
    font-size: 1.3rem;
    transition: all 0.3s ease;
}

.navbar .navbar-toggler:hover i {
    color: var(--jalay-rose, #d4af7a) !important;
    transform: scale(1.05);
}

/* ===== DARK MODE SUPPORT FOR HEADER ===== */
body.dark-mode .navbar,
body.dark-mode .navbar-brand-wrapper,
body.dark-mode .navbar-menu-wrapper,
body.jalay-dark-mode .navbar,
body.jalay-dark-mode .navbar-brand-wrapper,
body.jalay-dark-mode .navbar-menu-wrapper {
    background: linear-gradient(135deg, #1a1a1a 0%, #1e1e1e 100%) !important;
    border-bottom-color: rgba(212, 175, 122, 0.1);
}

body.dark-mode .navbar .nav-link i,
body.jalay-dark-mode .navbar .nav-link i {
    color: #3d8f8f !important;
}

body.dark-mode .navbar .nav-link:hover i,
body.jalay-dark-mode .navbar .nav-link:hover i {
    color: var(--jalay-rose, #d4af7a) !important;
}

body.dark-mode .dropdown-menu,
body.jalay-dark-mode .dropdown-menu {
    background: #2a2a2a;
    border-color: rgba(212, 175, 122, 0.2);
}

body.dark-mode .dropdown-item,
body.jalay-dark-mode .dropdown-item {
    color: #e0e0e0;
}

body.dark-mode .dropdown-item:hover,
body.jalay-dark-mode .dropdown-item:hover {
    background: rgba(61, 143, 143, 0.15) !important;
    color: var(--jalay-rose, #d4af7a) !important;
}

body.dark-mode .logo-main,
body.jalay-dark-mode .logo-main {
    background: linear-gradient(135deg, #3d8f8f 30%, var(--jalay-rose, #d4af7a) 70%);
    -webkit-background-clip: text;
    background-clip: text;
}

/* ===== RESPONSIVE HEADER ===== */
@media (max-width: 992px) {
    .logo-container {
        gap: 8px;
    }
    
    .logo-icon {
        width: 30px;
        height: 30px;
        background-size: 14px;
    }
    
    .logo-main {
        font-size: 1.1rem;
    }
    
    .nav-item.nav-profile .nav-link img {
        width: 32px;
        height: 32px;
    }
}

/* ===== ANIMATION FOR HEADER ITEMS ===== */
@keyframes jalayHeaderSlideIn {
    from {
        opacity: 0;
        transform: translateY(-10px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.navbar .nav-item {
    animation: jalayHeaderSlideIn 0.3s ease forwards;
}

/* ===== ADDITIONAL JALAY THEME TOUCHES ===== */
/* Active/Current page indicator in navbar */
.navbar .nav-link.active i {
    color: var(--jalay-rose, #d4af7a) !important;
    position: relative;
}

.navbar .nav-link.active i::after {
    content: '';
    position: absolute;
    bottom: -6px;
    left: 50%;
    transform: translateX(-50%);
    width: 4px;
    height: 4px;
    background: var(--jalay-rose, #d4af7a);
    border-radius: 50%;
}

/* Hover tooltip style for icons */
.navbar .nav-link {
    position: relative;
}

/* Custom scrollbar for dropdown menus */
.dropdown-menu::-webkit-scrollbar {
    width: 4px;
}

.dropdown-menu::-webkit-scrollbar-track {
    background: rgba(26, 95, 95, 0.05);
    border-radius: 4px;
}

.dropdown-menu::-webkit-scrollbar-thumb {
    background: var(--jalay-rose, #d4af7a);
    border-radius: 4px;
}
</style>



<nav class="navbar col-lg-12 col-12 p-0 fixed-top d-flex flex-row">

	<div class="text-center navbar-brand-wrapper d-flex align-items-center justify-content-start">

		<!-- ===== LOGO ===== -->

		<a class="navbar-brand brand-logo me-5" href="admin-dashboard">

			<div class="logo-container">

				<div class="logo-icon"></div>

				<div class="logo-main">CodeVerse</div>

			</div>

		</a>

		<a class="navbar-brand brand-logo-mini" href="">
			<div class="logo-container">

				<div class="logo-icon"></div>

			</div>
		</a>

	</div>



	<div class="navbar-menu-wrapper d-flex align-items-center justify-content-end">

		<button class="navbar-toggler navbar-toggler align-self-center"
			type="button" data-toggle="minimize">
			<span class="icon-menu"></span>
		</button>



		<ul class="navbar-nav mr-lg-2">

			<li class="nav-item nav-search d-none d-lg-block">

				<div class="input-group">

					<div class="input-group-prepend hover-cursor"
						id="navbar-search-icon">

						<span class="input-group-text" id="search">
							<i class="icon-search"></i>
						</span>

					</div>

					<input type="text"
						class="form-control"
						id="navbar-search-input"
						placeholder="Search now"
						aria-label="search"
						aria-describedby="search">

				</div>

			</li>

		</ul>



		<ul class="navbar-nav navbar-nav-right">


			<!-- NOTIFICATION -->

			<li class="nav-item dropdown">

				<a class="nav-link count-indicator dropdown-toggle"
				id="notificationDropdown"
				href="#"
				data-bs-toggle="dropdown">

				<i class="icon-bell mx-0"></i>
				<span class="count"></span>

				</a>


				<div class="dropdown-menu dropdown-menu-right navbar-dropdown preview-list"
				aria-labelledby="notificationDropdown">

				<p class="mb-0 font-weight-normal float-left dropdown-header">
				Notifications
				</p>

				<a class="dropdown-item preview-item">

				<div class="preview-thumbnail">
				<div class="preview-icon bg-success">
				<i class="ti-info-alt mx-0"></i>
				</div>
				</div>

				<div class="preview-item-content">
				<h6 class="preview-subject font-weight-normal">
				Application Error
				</h6>
				<p class="font-weight-light small-text mb-0 text-muted">
				Just now
				</p>
				</div>

				</a>



				<a class="dropdown-item preview-item">

				<div class="preview-thumbnail">
				<div class="preview-icon bg-warning">
				<i class="ti-settings mx-0"></i>
				</div>
				</div>

				<div class="preview-item-content">
				<h6 class="preview-subject font-weight-normal">
				Settings
				</h6>
				<p class="font-weight-light small-text mb-0 text-muted">
				Private message
				</p>
				</div>

				</a>



				<a class="dropdown-item preview-item">

				<div class="preview-thumbnail">
				<div class="preview-icon bg-info">
				<i class="ti-user mx-0"></i>
				</div>
				</div>

				<div class="preview-item-content">
				<h6 class="preview-subject font-weight-normal">
				New user registration
				</h6>
				<p class="font-weight-light small-text mb-0 text-muted">
				2 days ago
				</p>
				</div>

				</a>

				</div>

			</li>



			<!-- PROFILE -->

			<li class="nav-item nav-profile dropdown">

				<a class="nav-link dropdown-toggle"
				href="#"
				data-bs-toggle="dropdown"
				id="profileDropdown">

				<c:if test="${not empty sessionScope.user.profilePicURL}">
				<img src="${sessionScope.user.profilePicURL}" alt="profile"/>
				</c:if>

				<c:if test="${empty sessionScope.user.profilePicURL}">
				<img src="assets/images/faces/icon.jpg" alt="profile"/>
				</c:if>

				</a>


				<div class="dropdown-menu dropdown-menu-right navbar-dropdown"
				aria-labelledby="profileDropdown">

				<a class="dropdown-item">
				<i class="ti-settings text-primary"></i>
				Settings
				</a>

				<a class="dropdown-item" href="logout">
				<i class="ti-power-off text-primary"></i>
				Logout
				</a>

				</div>

			</li>



			<li class="nav-item nav-settings d-none d-lg-flex">
			<a class="nav-link" href="#">
			<i class="icon-ellipsis"></i>
			</a>
			</li>

		</ul>



		<button
		class="navbar-toggler navbar-toggler-right d-lg-none align-self-center"
		type="button"
		data-toggle="offcanvas">

		<span class="icon-menu"></span>

		</button>

	</div>

</nav>