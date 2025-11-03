<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
  <title>HealthMonitor - Mesures Physiologiques</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

  <style>
    :root {
      --primary: #1e88e5;
      --secondary: #2bb673;
      --accent: #f39c12;
      --bg: #f4f7fb;
      --white: #ffffff;
    }

    body {
      font-family: 'Poppins', Arial, sans-serif;
      background: linear-gradient(120deg, #e3f2fd, #e8f5e9);
      margin: 0;
      padding: 0;
      color: #2c3e50;
    }

    header {
      background-color: var(--primary);
      color: white;
      padding: 20px 40px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }

    header h2 {
      margin: 0;
      font-size: 1.8em;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    header h2 i { color: var(--accent); }

    .container {
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
      gap: 40px;
      padding: 30px;
    }

    /* Formulaire stylé */
    .form-card {
      background: var(--white);
      padding: 25px;
      border-radius: 12px;
      width: 380px;
      box-shadow: 0 6px 20px rgba(0,0,0,0.1);
      border-top: 5px solid var(--secondary);
    }

    .form-card h3 {
      color: var(--secondary);
      text-align: center;
      margin-bottom: 20px;
      font-weight: 600;
    }

    label {
      font-weight: 600;
      display: block;
      margin-bottom: 5px;
    }

    select, input[type=number] {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #ccc;
      border-radius: 6px;
      transition: 0.2s;
    }

    select:focus, input:focus {
      border-color: var(--primary);
      box-shadow: 0 0 6px rgba(30,136,229,0.3);
      outline: none;
    }

    button {
      background: var(--secondary);
      color: white;
      border: none;
      padding: 10px 14px;
      width: 100%;
      border-radius: 6px;
      font-weight: 600;
      font-size: 1em;
      cursor: pointer;
      transition: background 0.3s;
    }

    button:hover { background: #1e7a5f; }

    button i { margin-right: 6px; }

    /* Tableau stylé */
    .table-card {
      background: var(--white);
      border-radius: 12px;
      padding: 20px;
      box-shadow: 0 6px 20px rgba(0,0,0,0.1);
      border-top: 5px solid var(--primary);
      width: 800px;
      max-height: 500px;
      overflow-y: auto;
    }

    .table-card h3 {
      color: var(--primary);
      display: flex;
      align-items: center;
      gap: 8px;
      margin-bottom: 15px;
      font-weight: 600;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      text-align: center;
      font-size: 0.95em;
    }

    th {
      position: sticky;
      top: 0;
      background-color: var(--primary);
      color: white;
      padding: 10px;
      z-index: 2;
    }

    td {
      padding: 10px;
      border-bottom: 1px solid #eee;
    }

    tr:nth-child(even) { background-color: #f7fbff; }
    tr:hover { background-color: #e3f2fd; }

    footer {
      text-align: center;
      padding: 15px;
      color: #555;
      font-size: 0.9em;
      background: #f1f8f6;
      margin-top: 40px;
      border-top: 1px solid #ddd;
    }
  </style>
</head>

<body>

<header>
  <h2><i class="fa-solid fa-heart-pulse"></i> Mesures Physiologiques</h2>
</header>

<div class="container">
  <!-- 🧾 Formulaire -->
  <div class="form-card">
    <h3><i class="fa-solid fa-plus"></i> Ajouter une Mesure</h3>
    <form action="mesures" method="post">
      <label>Patient :</label>
      <select name="patientId" required>
        <option value="">-- Choisir un patient --</option>
        <c:forEach var="p" items="${patients}">
          <option value="${p.id}">${p.nom}</option>
        </c:forEach>
      </select>

      <label>Type de mesure :</label>
      <select name="type" required>
        <option value="">-- Sélectionnez un type de mesure --</option>
        <option value="Température">Température</option>
        <option value="Rythme cardiaque">Rythme cardiaque</option>
        <option value="Tension artérielle">Tension artérielle</option>
        <option value="Saturation en oxygène">Saturation en oxygène</option>
        <option value="Respiration">Respiration</option>
        <option value="Niveau de glucose">Niveau de glucose</option>
      </select>

      <label>Valeur mesurée :</label>
      <input type="number" name="valeur" step="0.1" required>

      <button type="submit"><i class="fa-solid fa-floppy-disk"></i> Enregistrer</button>
    </form>
  </div>

  <!-- 📋 Tableau -->
  <div class="table-card">
    <h3><i class="fa-solid fa-list"></i> Liste des Mesures</h3>

    <table>
      <tr>
        <th>ID</th>
        <th>Patient</th>
        <th>Type</th>
        <th>Valeur</th>
        <th>Date</th>
      </tr>

      <c:choose>
        <c:when test="${not empty mesures}">
          <c:forEach var="m" items="${mesures}">
            <tr>
              <td>${m.id}</td>
              <td>${m.patient.nom}</td>
              <td>${m.type}</td>
              <td>${m.valeur}</td>
              <td>${m.dateMesure}</td>
            </tr>
          </c:forEach>
        </c:when>
        <c:otherwise>
          <tr><td colspan="5" align="center">Aucune mesure enregistrée</td></tr>
        </c:otherwise>
      </c:choose>
    </table>
  </div>
</div>

<footer>
  © 2025 HealthMonitor — Suivi intelligent des données de santé 🩺
</footer>

</body>
</html>
