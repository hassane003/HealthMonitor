<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Génération automatique des données</title>
  <style>
    body {
      font-family: 'Segoe UI', Arial, sans-serif;
      background: linear-gradient(135deg, #e6f2ff, #f8fcff);
      margin: 0;
      padding: 0;
      color: #333;
    }
    header {
      background-color: #007acc;
      color: white;
      padding: 20px 40px;
      text-align: center;
      font-size: 1.6em;
      box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }
    main {
      text-align: center;
      padding: 60px 20px;
    }
    h2 { color: #007acc; font-size: 1.8em; margin-bottom: 10px; }
    p.subtitle { color: #555; font-size: 1.1em; margin-bottom: 30px; }
    form {
      display: inline-block;
      background: white;
      padding: 40px 50px;
      border-radius: 12px;
      box-shadow: 0 3px 12px rgba(0,0,0,0.1);
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    form:hover {
      transform: scale(1.02);
      box-shadow: 0 5px 18px rgba(0,0,0,0.15);
    }
    input[type="number"] {
      padding: 10px;
      width: 180px;
      border: 1px solid #ccc;
      border-radius: 6px;
      margin-bottom: 20px;
      font-size: 1em;
    }
    button {
      background-color: #007acc;
      color: white;
      border: none;
      padding: 12px 25px;
      border-radius: 8px;
      font-size: 1.1em;
      cursor: pointer;
      transition: background-color 0.3s, transform 0.2s;
    }
    button:hover {
      background-color: #005f99;
      transform: scale(1.05);
    }
    .message {
      background-color: #e8f9e8;
      border: 1px solid #a5e1a5;
      color: #2b6a2b;
      padding: 15px;
      width: 60%;
      margin: 30px auto;
      border-radius: 8px;
      font-size: 1.1em;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    }
    footer {
      margin-top: 60px;
      text-align: center;
      color: #777;
      font-size: 0.9em;
      padding-bottom: 20px;
    }
  </style>
</head>
<body>

<header>⚙️ Génération Automatique des Données - HealthMonitor</header>

<main>
  <h2>🩺 Simulation des Mesures Physiologiques</h2>
  <p class="subtitle">
    Cette fonctionnalité génère automatiquement des valeurs réalistes de santé pour vos patients existants.
  </p>

  <form action="generate" method="post">
    <label>Nombre de mesures par capteur :</label><br>
    <input type="number" name="count" value="20" min="1" max="1000"><br><br>
    <button type="submit">▶️ Lancer la génération</button>
  </form>

  <% String message = (String) request.getAttribute("message");
    if (message != null) { %>
  <div class="message"><%= message %></div>
  <% } %>
</main>

<footer>
  © 2025 HealthMonitor • Génération automatique des données vitales 🩺
</footer>

</body>
</html>
