<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<html>
<head>
  <title>HealthMonitor - Gestion des Patients</title>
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

    header h2 i {
      color: var(--accent);
    }

    .container {
      display: flex;
      justify-content: space-around;
      align-items: flex-start;
      flex-wrap: wrap;
      padding: 30px;
      gap: 40px;
    }

    /* 🎯 Formulaire stylé */
    .form-card {
      background: var(--white);
      padding: 25px;
      border-radius: 12px;
      width: 350px;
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

    input[type=text], input[type=number] {
      width: 100%;
      padding: 10px;
      margin-bottom: 15px;
      border: 1px solid #ccc;
      border-radius: 6px;
      transition: all 0.2s;
    }

    input:focus {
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

    button:hover {
      background: #1e7a5f;
    }

    button i {
      margin-right: 6px;
    }

    /* 📋 Tableau stylé et scrollable */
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

    tr:nth-child(even) {
      background-color: #f7fbff;
    }

    tr:hover {
      background-color: #e3f2fd;
    }

    /* 🌈 Indicateur sexe */
    .homme {
      color: #1976d2;
      font-weight: 600;
    }

    .femme {
      color: #e91e63;
      font-weight: 600;
    }

    /* 🦶 Footer */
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
  <h2><i class="fa-solid fa-user-doctor"></i> Gestion des Patients</h2>
</header>

<div class="container">
  <!-- 🧾 Formulaire -->
  <div class="form-card">
    <h3><i class="fa-solid fa-user-plus"></i> Ajouter un Patient</h3>
    <form action="patients" method="post">
      <label>Nom :</label>
      <input type="text" name="nom" placeholder="Nom du patient" required>

      <label>Âge :</label>
      <input type="number" name="age" placeholder="Âge en années" required>

      <label>Sexe :</label>
      <input type="text" name="sexe" placeholder="Homme / Femme" required>

      <button type="submit"><i class="fa-solid fa-floppy-disk"></i> Enregistrer</button>
    </form>
  </div>

  <!-- 📋 Tableau -->
  <div class="table-card">
    <h3><i class="fa-solid fa-list"></i> Liste des Patients</h3>

    <table>
      <tr>
        <th>ID</th>
        <th>Nom</th>
        <th>Âge</th>
        <th>Sexe</th>
      </tr>

      <%
        java.util.List<com.healthmonitor.model.Patient> patients =
                (java.util.List<com.healthmonitor.model.Patient>) request.getAttribute("patients");

        if (patients != null && !patients.isEmpty()) {
          for (com.healthmonitor.model.Patient p : patients) {
      %>
      <tr>
        <td><%= p.getId() %></td>
        <td><%= p.getNom() %></td>
        <td><%= p.getAge() %></td>
        <td class="<%= p.getSexe().equalsIgnoreCase("Homme") ? "homme" : "femme" %>"><%= p.getSexe() %></td>
      </tr>
      <%
        }
      } else {
      %>
      <tr><td colspan="4" style="text-align:center;">Aucun patient enregistré</td></tr>
      <%
        }
      %>
    </table>
  </div>
</div>

<footer>
  © 2025 HealthMonitor — Gestion et suivi des patients 🩺
</footer>

</body>
</html>
