<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<html>
<head>
  <title>HealthMonitor</title>
  <style>
    :root {
      --primary: #00bfa5;    /* Vert turquoise médical */
      --secondary: #1976d2;  /* Bleu clinique */
      --accent: #00acc1;     /* Bleu-vert doux */
      --bg-light: #e8fdf7;   /* Fond très clair */
      --white: #ffffff;
      --text-dark: #2c3e50;
    }

    body {
      font-family: 'Segoe UI', Roboto, Arial, sans-serif;
      background: linear-gradient(135deg, #e8f5e9 0%, #e3f2fd 100%);
      color: var(--text-dark);
      margin: 0;
      padding: 0;
      text-align: center;
      min-height: 100vh;
    }

    header {
      background: linear-gradient(90deg, var(--primary), var(--secondary));
      color: white;
      padding: 28px 0;
      font-size: 1.8em;
      font-weight: 600;
      letter-spacing: 0.5px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    }

    h2 {
      margin-top: 50px;
      color: var(--secondary);
      font-size: 2.3em;
      text-shadow: 1px 1px 3px rgba(0,0,0,0.1);
    }

    p.desc {
      width: 70%;
      margin: 15px auto 40px;
      color: #444;
      font-size: 1.15em;
      line-height: 1.7em;
    }

    .dashboard-grid {
      display: grid;
      grid-template-columns: repeat(3, 1fr);
      gap: 35px;
      justify-items: center;
      max-width: 1100px;
      margin: 0 auto 70px;
    }

    .card {
      background: var(--white);
      border-radius: 18px;
      width: 270px;
      padding: 35px 20px;
      box-shadow: 0 6px 15px rgba(0, 0, 0, 0.08);
      transition: all 0.35s ease;
      position: relative;
      overflow: hidden;
    }

    .card::before {
      content: "";
      position: absolute;
      top: 0; left: 0;
      width: 100%; height: 100%;
      background: linear-gradient(135deg, var(--primary), var(--secondary));
      opacity: 0;
      transition: opacity 0.35s ease;
      border-radius: 18px;
      z-index: 0;
    }

    .card:hover::before {
      opacity: 0.15;
    }

    .card:hover {
      transform: translateY(-8px);
      box-shadow: 0 12px 25px rgba(0, 0, 0, 0.15);
    }

    .card a {
      position: relative;
      z-index: 2;
      display: block;
      text-decoration: none;
      color: var(--secondary);
      font-weight: 600;
      font-size: 1.15em;
      transition: color 0.3s ease;
    }

    .card a:hover {
      color: var(--primary);
    }

    .icon {
      font-size: 50px;
      color: var(--primary);
      margin-bottom: 15px;
      transition: transform 0.3s ease;
    }

    .card:hover .icon {
      transform: scale(1.15);
    }

    footer {
      margin-top: 40px;
      padding: 18px;
      color: #555;
      font-size: 0.95em;
      border-top: 1px solid #ddd;
      background-color: #f9fcfd;
    }

    /* 🌐 Responsive */
    @media (max-width: 1024px) {
      .dashboard-grid { grid-template-columns: repeat(2, 1fr); }
      p.desc { width: 85%; }
    }

    @media (max-width: 700px) {
      .dashboard-grid { grid-template-columns: 1fr; }
      p.desc { width: 90%; font-size: 1em; }
      h2 { font-size: 1.9em; }
    }
  </style>

  <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
        crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>

<body>

<header>
  <i class="fa-solid fa-heart-pulse"></i> HealthMonitor
</header>

<h2>Bienvenue sur votre espace <span style="color: var(--primary);">HealthMonitor</span> 🩺</h2>

<p class="desc">
  Surveillez l’état de santé de vos patients, gérez vos capteurs et visualisez les statistiques médicales en toute simplicité.
  HealthMonitor met à votre disposition des outils précis, modernes et intuitifs pour une gestion efficace des données physiologiques.
</p>

<div class="dashboard-grid">
  <div class="card">
    <a href="patients">
      <i class="fa-solid fa-user-group icon"></i><br>
      Gestion des Patients
    </a>
  </div>

  <div class="card">
    <a href="capteurs">
      <i class="fa-solid fa-microchip icon"></i><br>
      Gestion des Capteurs
    </a>
  </div>

  <div class="card">
    <a href="mesures">
      <i class="fa-solid fa-heart-pulse icon"></i><br>
      Mesures Physiologiques
    </a>
  </div>

  <div class="card">
    <a href="generate">
      <i class="fa-solid fa-dna icon"></i><br>
      Génération Automatique
    </a>
  </div>

  <div class="card">
    <a href="pages/patients_risque.jsp">
      <i class="fa-solid fa-triangle-exclamation icon"></i><br>
      Patients à Risque
    </a>
  </div>

  <div class="card">
    <a href="pages/stats.jsp">
      <i class="fa-solid fa-chart-line icon"></i><br>
      Statistiques Globales
    </a>
  </div>
</div>

<footer>
  © 2025 <b>HealthMonitor</b> — Système intelligent de suivi et d’analyse des données médicales en temps réel.
</footer>

</body>
</html>
