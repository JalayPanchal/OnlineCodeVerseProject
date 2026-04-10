<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Dashboard</title>

<jsp:include page="AdminCSS.jsp"></jsp:include>

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">

<!-- Chart JS -->
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>


  /* ============================================
     PREMIUM COLOR PALETTE - Dark Teal & Rose Gold
     Luxury Admin Dashboard Theme
  ============================================ */
  
  :root {
    /* Primary - Deep Teal */
    --primary: #1a5f5f;
    --primary-dark: #0e4545;
    --primary-light: #2a7f7f;
    --primary-glow: rgba(26, 95, 95, 0.15);
    
    /* Secondary - Rose Gold */
    --secondary: #d4af7a;
    --secondary-dark: #c49a6c;
    --secondary-light: #e8cfa6;
    --secondary-glow: rgba(212, 175, 122, 0.2);
    
    /* Accent Colors */
    --accent-purple: #9b6b9e;
    --accent-coral: #e88d67;
    --accent-gold: #c9a84c;
    --accent-sage: #88a996;
    
    /* Status Colors */
    --upcoming: #5b8c8c;
    --ongoing: #e8a87c;
    --completed: #7faa8b;
    
    /* Background & Surface */
    --bg-page: #faf6f0;
    --surface: #ffffff;
    --surface-elevated: #fefcf8;
    --surface-hover: #f8f4ed;
    --border: #e8e0d5;
    --border-light: #f0ebe3;
    
    /* Text Colors */
    --text-primary: #2c3e3e;
    --text-secondary: #6b7c7c;
    --text-muted: #a6b4b4;
    
    /* Shadows - Soft & Elegant */
    --shadow-sm: 0 2px 8px rgba(0, 0, 0, 0.04);
    --shadow-md: 0 8px 24px rgba(0, 0, 0, 0.06);
    --shadow-lg: 0 16px 40px rgba(0, 0, 0, 0.08);
    --shadow-xl: 0 24px 56px rgba(0, 0, 0, 0.12);
    --shadow-glow: 0 0 0 3px rgba(26, 95, 95, 0.1);
    
    /* Border Radius */
    --radius-sm: 8px;
    --radius-md: 14px;
    --radius-lg: 20px;
    --radius-xl: 28px;
    --radius-2xl: 36px;
    
    /* Transitions */
    --transition-fast: 200ms cubic-bezier(0.4, 0, 0.2, 1);
    --transition-base: 300ms cubic-bezier(0.4, 0, 0.2, 1);
    --transition-slow: 500ms cubic-bezier(0.4, 0, 0.2, 1);
  }

  /* Dark Mode - Midnight Velvet */
  @media (prefers-color-scheme: dark) {
    :root {
      --bg-page: #121212;
      --surface: #1e1e1e;
      --surface-elevated: #2a2a2a;
      --surface-hover: #252525;
      --border: #333333;
      --border-light: #2a2a2a;
      --text-primary: #f0ebe3;
      --text-secondary: #c9c5b8;
      --text-muted: #8a877d;
      --primary: #3d8f8f;
      --primary-dark: #2a6b6b;
    }
  }

  /* Manual Dark Mode */
  body.dark-mode {
    --bg-page: #121212;
    --surface: #1e1e1e;
    --surface-elevated: #2a2a2a;
    --surface-hover: #252525;
    --border: #333333;
    --border-light: #2a2a2a;
    --text-primary: #f0ebe3;
    --text-secondary: #c9c5b8;
    --text-muted: #8a877d;
  }

  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
  }

  body {
    font-family: 'Plus Jakarta Sans', sans-serif;
    background: var(--bg-page);
    color: var(--text-primary);
    transition: background var(--transition-base), color var(--transition-base);
  }

  /* ============================================
     CONTENT WRAPPER - Keep Structure
  ============================================ */
  
  .content-wrapper {
    padding: 2rem 2rem 1rem !important;
    background: var(--bg-page) !important;
    animation: contentGlide 0.6s var(--transition-base);
  }

  @keyframes contentGlide {
    from {
      opacity: 0;
      transform: translateY(30px) scale(0.98);
    }
    to {
      opacity: 1;
      transform: translateY(0) scale(1);
    }
  }

  /* ============================================
     WELCOME SECTION - Luxury Typography
  ============================================ */
  
  .welcome-badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: linear-gradient(135deg, var(--primary), var(--primary-dark));
    color: white;
    font-family: 'Plus Jakarta Sans', sans-serif;
    font-size: 0.7rem;
    font-weight: 700;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    padding: 6px 18px;
    border-radius: 50px;
    margin-bottom: 1.2rem;
    box-shadow: var(--shadow-md);
    position: relative;
    overflow: hidden;
  }

  .welcome-badge::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
    transition: left 0.5s;
  }

  .welcome-badge:hover::before {
    left: 100%;
  }

  .welcome-title {
    font-family: 'Cormorant Garamond', serif;
    font-size: 2.2rem;
    font-weight: 700;
    letter-spacing: -0.01em;
    color: var(--text-primary);
    margin-bottom: 0.5rem;
  }

  .welcome-title span {
    background: linear-gradient(135deg, var(--primary), var(--secondary));
    -webkit-background-clip: text;
    background-clip: text;
    color: transparent;
    position: relative;
  }

  .welcome-title span::after {
    content: '';
    position: absolute;
    bottom: -5px;
    left: 0;
    width: 100%;
    height: 2px;
    background: linear-gradient(90deg, var(--primary), var(--secondary));
    transform: scaleX(0);
    transform-origin: left;
    transition: transform var(--transition-base);
  }

  .welcome-title:hover span::after {
    transform: scaleX(1);
  }

  .text-muted-custom {
    color: var(--text-muted);
    font-size: 0.9rem;
    margin-bottom: 2rem;
    border-left: 3px solid var(--secondary);
    padding-left: 14px;
    font-weight: 500;
  }

  /* ============================================
     SECTION LABEL - Elegant Divider
  ============================================ */
  
  .section-label {
    font-size: 0.7rem;
    font-weight: 800;
    letter-spacing: 2px;
    text-transform: uppercase;
    color: var(--primary);
    margin: 1.8rem 0 1.2rem;
    display: flex;
    align-items: center;
    gap: 12px;
  }

  .section-label i {
    color: var(--secondary);
    font-size: 0.9rem;
  }

  .section-label::after {
    content: '';
    flex: 1;
    height: 1px;
    background: linear-gradient(90deg, var(--secondary), transparent);
  }

  /* ============================================
     STAT CARDS - Premium Glass Effect
  ============================================ */
  
  .stat-card {
    border: none;
    border-radius: var(--radius-xl);
    padding: 1.6rem;
    position: relative;
    overflow: hidden;
    cursor: default;
    transition: all var(--transition-base);
    background: var(--surface);
    backdrop-filter: blur(0px);
    box-shadow: var(--shadow-md);
    animation: cardFloat 0.5s ease backwards;
    border: 1px solid var(--border-light);
  }

  .stat-card:hover {
    transform: translateY(-8px) scale(1.02);
    box-shadow: var(--shadow-xl);
  }

  .stat-card::before {
    content: '';
    position: absolute;
    top: -50%;
    right: -50%;
    width: 200%;
    height: 200%;
    background: radial-gradient(circle, var(--primary-glow), transparent 70%);
    opacity: 0;
    transition: opacity var(--transition-base);
    pointer-events: none;
  }

  .stat-card:hover::before {
    opacity: 1;
  }

  .stat-card p {
    font-size: 0.7rem;
    font-weight: 800;
    letter-spacing: 1.5px;
    text-transform: uppercase;
    color: var(--primary);
    margin-bottom: 0.6rem;
    display: flex;
    align-items: center;
    gap: 6px;
  }

  .stat-card h2 {
    font-family: 'Cormorant Garamond', serif;
    font-size: 2.6rem;
    font-weight: 700;
    line-height: 1;
    color: var(--text-primary);
    position: relative;
    z-index: 1;
  }

  .stat-icon {
    position: absolute;
    bottom: 16px;
    right: 20px;
    font-size: 2.8rem;
    opacity: 0.12;
    transition: all var(--transition-base);
  }

  .stat-card:hover .stat-icon {
    opacity: 0.25;
    transform: scale(1.1) rotate(5deg);
  }

  /* Card Color Variants */
  .card-teal { background: linear-gradient(135deg, var(--surface), var(--surface)); border-bottom: 3px solid var(--primary); }
  .card-rose { background: linear-gradient(135deg, var(--surface), var(--surface)); border-bottom: 3px solid var(--secondary); }
  .card-gold { background: linear-gradient(135deg, var(--surface), var(--surface)); border-bottom: 3px solid var(--accent-gold); }
  .card-coral { background: linear-gradient(135deg, var(--surface), var(--surface)); border-bottom: 3px solid var(--accent-coral); }

  /* Event Cards */
  .card-upcoming { background: linear-gradient(135deg, var(--surface), rgba(91, 140, 140, 0.05)); border-left: 4px solid var(--upcoming); }
  .card-ongoing { background: linear-gradient(135deg, var(--surface), rgba(232, 168, 124, 0.05)); border-left: 4px solid var(--ongoing); }
  .card-completed { background: linear-gradient(135deg, var(--surface), rgba(127, 170, 139, 0.05)); border-left: 4px solid var(--completed); }

  /* Animations */
  @keyframes cardFloat {
    from {
      opacity: 0;
      transform: translateY(40px);
    }
    to {
      opacity: 1;
      transform: translateY(0);
    }
  }

  .stat-card:nth-child(1) { animation-delay: 0.05s; }
  .stat-card:nth-child(2) { animation-delay: 0.1s; }
  .stat-card:nth-child(3) { animation-delay: 0.15s; }
  .stat-card:nth-child(4) { animation-delay: 0.2s; }

  /* ============================================
     QUICK ACTION BUTTONS - Elegant
  ============================================ */
  
  .action-btn {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 0.9rem 1.2rem;
    border-radius: var(--radius-lg);
    font-family: 'Plus Jakarta Sans', sans-serif;
    font-weight: 700;
    font-size: 0.85rem;
    letter-spacing: 0.3px;
    text-decoration: none !important;
    border: none;
    cursor: pointer;
    transition: all var(--transition-base);
    background: var(--surface);
    color: var(--text-primary);
    box-shadow: var(--shadow-sm);
    position: relative;
    overflow: hidden;
  }

  .action-btn::before {
    content: '';
    position: absolute;
    top: 50%;
    left: 50%;
    width: 0;
    height: 0;
    border-radius: 50%;
    background: rgba(255,255,255,0.2);
    transform: translate(-50%, -50%);
    transition: width 0.6s, height 0.6s;
  }

  .action-btn:hover::before {
    width: 300px;
    height: 300px;
  }

  .action-btn i {
    font-size: 1rem;
    transition: transform var(--transition-fast);
  }

  .action-btn:hover {
    transform: translateY(-3px);
    box-shadow: var(--shadow-lg);
  }

  .action-btn:hover i {
    transform: scale(1.1);
  }

  .action-btn-primary { background: linear-gradient(135deg, var(--primary), var(--primary-dark)); color: white; }
  .action-btn-primary:hover { background: linear-gradient(135deg, var(--primary-dark), var(--primary)); }

  .action-btn-success { background: linear-gradient(135deg, var(--accent-sage), #6b8f7e); color: white; }
  .action-btn-success:hover { background: linear-gradient(135deg, #6b8f7e, var(--accent-sage)); }

  .action-btn-warning { background: linear-gradient(135deg, var(--secondary), var(--secondary-dark)); color: var(--primary-dark); }
  .action-btn-warning:hover { background: linear-gradient(135deg, var(--secondary-dark), var(--secondary)); }

  .action-btn-info { background: linear-gradient(135deg, var(--accent-purple), #7a5a7e); color: white; }
  .action-btn-info:hover { background: linear-gradient(135deg, #7a5a7e, var(--accent-purple)); }

  /* ============================================
     CHART CARD - Elegant Center
  ============================================ */
  
  .chart-card {
    background: var(--surface);
    border-radius: var(--radius-2xl);
    box-shadow: var(--shadow-lg);
    padding: 2rem;
    transition: all var(--transition-base);
    border: 1px solid var(--border-light);
  }

  .chart-card:hover {
    transform: translateY(-6px);
    box-shadow: var(--shadow-xl);
  }

  .chart-card-title {
    font-family: 'Cormorant Garamond', serif;
    font-size: 1.4rem;
    font-weight: 700;
    color: var(--text-primary);
    margin-bottom: 0.3rem;
  }

  .chart-card-subtitle {
    font-size: 0.8rem;
    color: var(--text-muted);
    margin-bottom: 1.8rem;
  }

  .chart-wrapper {
    display: flex;
    justify-content: center;
    align-items: center;
    max-width: 500px;
    margin: 0 auto;
  }

  /* ============================================
     TABLE - Premium Design
  ============================================ */
  
  .table-card {
    background: var(--surface);
    border-radius: var(--radius-2xl);
    box-shadow: var(--shadow-md);
    padding: 1.5rem 1.8rem;
    transition: all var(--transition-base);
    border: 1px solid var(--border-light);
  }

  .table-card:hover {
    box-shadow: var(--shadow-xl);
  }

  .table-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 1.2rem;
    flex-wrap: wrap;
    gap: 10px;
  }

  .table-card-title {
    font-family: 'Cormorant Garamond', serif;
    font-size: 1.2rem;
    font-weight: 700;
    color: var(--text-primary);
  }

  .badge-count {
    background: linear-gradient(135deg, var(--primary), var(--primary-light));
    color: white;
    font-size: 0.7rem;
    font-weight: 700;
    padding: 3px 12px;
    border-radius: 40px;
    margin-left: 8px;
  }

  .view-all-link {
    font-size: 0.8rem;
    font-weight: 700;
    color: var(--secondary);
    text-decoration: none;
    transition: all var(--transition-fast);
  }

  .view-all-link:hover {
    color: var(--secondary-dark);
    transform: translateX(6px);
    display: inline-block;
  }

  /* Table Styles */
  .styled-table {
    width: 100%;
    border-collapse: collapse;
  }

  .styled-table thead tr {
    border-bottom: 2px solid var(--border);
  }

  .styled-table thead th {
    font-size: 0.7rem;
    font-weight: 800;
    letter-spacing: 1px;
    text-transform: uppercase;
    color: var(--primary);
    padding: 0.8rem 0.8rem;
    text-align: left;
  }

  .styled-table tbody tr {
    border-bottom: 1px solid var(--border-light);
    transition: all var(--transition-fast);
  }

  .styled-table tbody tr:hover {
    background: var(--surface-hover);
    transform: scale(1.01);
  }

  .styled-table tbody td {
    padding: 1rem 0.8rem;
    font-size: 0.88rem;
    color: var(--text-secondary);
    font-weight: 500;
  }

  /* Status Pills */
  .pill {
    display: inline-block;
    padding: 4px 14px;
    border-radius: 40px;
    font-size: 0.7rem;
    font-weight: 700;
    letter-spacing: 0.3px;
    white-space: nowrap;
    transition: all var(--transition-fast);
  }

  .pill-upcoming { background: rgba(91, 140, 140, 0.15); color: var(--upcoming); border: 1px solid var(--upcoming); }
  .pill-ongoing { background: rgba(232, 168, 124, 0.15); color: var(--ongoing); border: 1px solid var(--ongoing); }
  .pill-completed { background: rgba(127, 170, 139, 0.15); color: var(--completed); border: 1px solid var(--completed); }

  /* ============================================
     RESPONSIVE
  ============================================ */
  
  @media (max-width: 768px) {
    .content-wrapper {
      padding: 1rem !important;
    }
    
    .stat-card h2 {
      font-size: 1.8rem;
    }
    
    .stat-card {
      padding: 1rem;
    }
    
    .action-btn {
      padding: 0.7rem 1rem;
      font-size: 0.75rem;
    }
    
    .welcome-title {
      font-size: 1.6rem;
    }
  }

  /* Dark Mode Toggle */
  .theme-toggle-btn {
    position: fixed;
    bottom: 24px;
    right: 24px;
    width: 52px;
    height: 52px;
    border-radius: 50%;
    background: var(--surface);
    border: 2px solid var(--secondary);
    color: var(--secondary);
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1.3rem;
    transition: all var(--transition-base);
    box-shadow: var(--shadow-lg);
    z-index: 1000;
    backdrop-filter: blur(10px);
  }

  .theme-toggle-btn:hover {
    transform: scale(1.1) rotate(15deg);
    background: var(--secondary);
    color: var(--surface);
  }

</style>
</head>

<body>

<div class="container-scroller">

  <!-- HEADER -->
  <jsp:include page="AdminHeader.jsp"></jsp:include>

  <div class="container-fluid page-body-wrapper">

    <!-- SIDEBAR -->
    <jsp:include page="AdminLeftSidebar.jsp"></jsp:include>

    <div class="main-panel">
      <div class="content-wrapper">

        <!-- ===========================
             WELCOME
        =========================== -->
        <div class="welcome-badge">Admin Dashboard</div>

        <c:if test="${not empty sessionScope.user}">
          <h3 class="welcome-title mb-1">
            Welcome back, <span>${sessionScope.user.firstName} ${sessionScope.user.lastName}</span>
          </h3>
        </c:if>

        <p class="text-muted-custom">Hackathon Management Dashboard — Overview</p>


        <!-- ===========================
             MAIN STATS ROW
        =========================== -->
        <div class="section-label">Core Metrics</div>

        <div class="row g-3 mb-3">

          <div class="col-md-3">
            <div class="stat-card card-oxford">
              <p>Total Users</p>
              <h2>${totalUsers}</h2>
              <div class="stat-icon">👥</div>
            </div>
          </div>

          <div class="col-md-3">
            <div class="stat-card card-eton">
              <p>Total Categories</p>
              <h2>${totalCategories}</h2>
              <div class="stat-icon">🏷</div>
            </div>
          </div>

          <div class="col-md-3">
            <div class="stat-card card-sage">
              <p>Total Hackathons</p>
              <h2>${totalHackathons}</h2>
              <div class="stat-icon">💻</div>
            </div>
          </div>

          <div class="col-md-3">
            <div class="stat-card card-gold">
              <p>Active Hackathons</p>
              <h2>${activeHackathons}</h2>
              <div class="stat-icon">⚡</div>
            </div>
          </div>

        </div>


        <!-- ===========================
             EXTRA STATS ROW
        =========================== -->
        <div class="section-label">Event Breakdown</div>

        <div class="row g-3 mb-4">

          <div class="col-md-4">
            <div class="stat-card card-upcoming">
              <p>Upcoming</p>
              <h2>${upcomingCount}</h2>
              <div class="stat-icon">🗓</div>
            </div>
          </div>

          <div class="col-md-4">
            <div class="stat-card card-ongoing">
              <p>Ongoing</p>
              <h2>${ongoingCount}</h2>
              <div class="stat-icon">🔥</div>
            </div>
          </div>

          <div class="col-md-4">
            <div class="stat-card card-completed">
              <p>Completed</p>
              <h2>${completedCount}</h2>
              <div class="stat-icon">✅</div>
            </div>
          </div>

        </div>


        <!-- ===========================
             QUICK ACTIONS
        =========================== -->
        <div class="section-label">Quick Actions</div>

        <div class="row g-2 mb-4">

          <div class="col-md-3">
            <a href="newHackathon" class="action-btn action-btn-primary w-100 justify-content-center">
              ＋ Create Hackathon
            </a>
          </div>

          <div class="col-md-3">
            <a href="newCategory" class="action-btn action-btn-success w-100 justify-content-center">
              ＋ Add Category
            </a>
          </div>

          <div class="col-md-3">
            <a href="listHackathon" class="action-btn action-btn-warning w-100 justify-content-center">
              ⚙ Manage Hackathons
            </a>
          </div>

          <div class="col-md-3">
            <a href="listUser" class="action-btn action-btn-info w-100 justify-content-center">
              👤 Manage Users
            </a>
          </div>

        </div>


        <!-- ===========================
             CHART — CENTERED
        =========================== -->
        <div class="section-label">Analytics</div>

        <div class="row mb-4">
          <div class="col-md-8 offset-md-2">
            <div class="chart-card text-center">
              <h4 class="chart-card-title">Hackathon Status Overview</h4>
              <p class="chart-card-subtitle">Distribution of hackathons by current status</p>
              <div class="chart-wrapper">
                <canvas id="hackathonChart"></canvas>
              </div>
            </div>
          </div>
        </div>


        <!-- ===========================
             RECENT HACKATHONS TABLE
        =========================== -->
        <div class="section-label">Recent Hackathons</div>

        <div class="row mb-4">
          <div class="col-md-12">
            <div class="table-card">

              <div class="table-header">
                <div>
                  <span class="table-card-title">Recent Hackathons</span>
                  <span class="badge-count">${totalHackathons}</span>
                </div>
                <a href="listHackathon" class="view-all-link">View All →</a>
              </div>

              <div class="table-responsive">
                <table class="styled-table">
                  <thead>
                    <tr>
                      <th>Title</th>
                      <th>Status</th>
                      <th>Event Type</th>
                      <th>Registration End</th>
                    </tr>
                  </thead>
                  <tbody>

                    <c:forEach var="h" items="${recentHackathons}">
                      <tr>
                        <td><strong>${h.title}</strong></td>
                           <td>
                      <c:choose>
                        <c:when test="${h.status == 'UPCOMING'}">
                          <span class="pill pill-upcoming">${h.status}</span>
                        </c:when>
                        <c:when test="${h.status == 'ONGOING'}">
                          <span class="pill pill-ongoing">${h.status}</span>
                        </c:when>
                        <c:otherwise>
                          <span class="pill pill-completed">${h.status}</span>
                        </c:otherwise>
                      </c:choose>
                    </td>
                        <td>${h.eventType}</td>
                        <td>${h.registrationEndDate}</td>
                      </tr>
                    </c:forEach>

                    <c:if test="${empty recentHackathons}">
                      <tr>
                        <td colspan="4" style="text-align:center; color:var(--muted); padding:2rem 0;">
                          No recent hackathons found
                        </td>
                      </tr>
                    </c:if>

                  </tbody>
                </table>
              </div>

            </div>
          </div>
        </div>


      </div>

      <!-- FOOTER -->
      <jsp:include page="AdminFooter.jsp"></jsp:include>

    </div>
  </div>
</div>


<!-- ===========================
     CHART SCRIPT
=========================== -->
<script>

const ctx = document.getElementById('hackathonChart');

// Animate in
ctx.style.opacity = '0';
ctx.style.transform = 'translateY(20px)';
ctx.style.transition = 'opacity 0.6s ease, transform 0.6s ease';

setTimeout(() => {
  ctx.style.opacity = '1';
  ctx.style.transform = 'translateY(0)';
}, 400);

new Chart(ctx, {

  type: 'bar',

  data: {
    labels: ['Upcoming', 'Ongoing', 'Completed'],
    datasets: [{
      label: 'Hackathons',
      data: [${upcomingCount}, ${ongoingCount}, ${completedCount}],
      backgroundColor: [
        'rgba(45, 106, 79, 0.85)',
        'rgba(181, 87, 59, 0.85)',
        'rgba(44, 74, 110, 0.85)'
      ],
      borderColor: [
        'rgba(45, 106, 79, 1)',
        'rgba(181, 87, 59, 1)',
        'rgba(44, 74, 110, 1)'
      ],
      borderWidth: 0,
      borderRadius: 10,
      borderSkipped: false,
      barThickness: 60,
      hoverBackgroundColor: [
        'rgba(45, 106, 79, 1)',
        'rgba(181, 87, 59, 1)',
        'rgba(44, 74, 110, 1)'
      ]
    }]
  },

  options: {
    responsive: true,
    maintainAspectRatio: true,

    plugins: {
      legend: { display: false },
      tooltip: {
        backgroundColor: '#0E1F3D',
        titleColor: '#C9A84C',
        bodyColor: '#FFFFFF',
        padding: 12,
        cornerRadius: 8,
        titleFont: { family: 'DM Sans', weight: '600', size: 13 },
        bodyFont:  { family: 'DM Sans', size: 13 },
        callbacks: {
          label: function(item) {
            var n = item.parsed.y;
            return '  ' + n + (n == 1 ? ' hackathon' : ' hackathons');
          }
        }
      }
    },

    scales: {
      y: {
        beginAtZero: true,
        ticks: {
          stepSize: 1,
          color: '#8C97A4',
          font: { family: 'DM Sans', size: 12 }
        },
        grid: { color: '#F0EDE6', drawBorder: false }
      },
      x: {
        ticks: {
          color: '#4B5B6E',
          font: { family: 'DM Sans', size: 13, weight: '600' }
        },
        grid: { display: false }
      }
    },

    animation: {
      duration: 1400,
      easing: 'easeOutQuart',
      delay: (ctx) => ctx.dataIndex * 200
    }
  }

});

</script>

</body>
</html>
