<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*" %>

<html>
<head>
  <title>Statistiques Globales - HealthMonitor</title>
  <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/chartjs-plugin-annotation@2.2.1"></script>

  <style>
    :root {
      --primary: #2bb673;
      --secondary: #1e88e5;
      --light: #f4f9f6;
      --white: #ffffff;
    }

    body {
      font-family: 'Segoe UI', Roboto, Arial, sans-serif;
      background: linear-gradient(120deg, #e8f5e9, #e3f2fd);
      color: #2c3e50;
      margin: 0;
      padding: 0;
    }

    header {
      background-color: var(--secondary);
      color: white;
      padding: 20px;
      text-align: center;
      box-shadow: 0 2px 6px rgba(0,0,0,0.15);
    }

    .content {
      background: var(--white);
      width: 85%;
      margin: 40px auto;
      padding: 25px;
      border-radius: 12px;
      box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }

    h3 {
      color: var(--secondary);
      margin-top: 0;
    }

    p.desc {
      font-size: 1.05em;
      color: #555;
      margin-bottom: 20px;
    }

    table {
      width: 100%;
      border-collapse: collapse;
      background: var(--white);
      box-shadow: 0 2px 4px rgba(0,0,0,0.1);
      border-radius: 10px;
      overflow: hidden;
    }

    th, td {
      padding: 10px 12px;
      border-bottom: 1px solid #ddd;
      text-align: center;
    }

    th {
      background-color: var(--secondary);
      color: white;
    }

    tr:nth-child(even) { background-color: #f2f8fc; }
    tr:hover { background-color: #e6f0f9; }

    .charts {
      display: flex;
      justify-content: center;
      flex-wrap: wrap;
      gap: 40px;
      margin-top: 40px;
    }

    .chart-card {
      text-align: center;
      width: 400px;
    }

    canvas {
      background: white;
      border-radius: 10px;
      padding: 20px;
      box-shadow: 0 2px 6px rgba(0,0,0,0.1);
      width: 100%;
      height: 300px;
    }

    #pieChart {
      width: 250px !important;
      height: 250px !important;
      margin: 0 auto;
    }

    .chart-desc {
      margin-top: 10px;
      color: #555;
      font-size: 0.95em;
      text-align: center;
      line-height: 1.4;
    }

    .error {
      background-color: #ffebee;
      color: #c62828;
      padding: 15px;
      border: 1px solid #ef9a9a;
      border-radius: 8px;
      margin-bottom: 20px;
      text-align: center;
    }

    footer {
      text-align: center;
      color: #777;
      font-size: 0.9em;
      margin-top: 40px;
      padding-bottom: 20px;
    }
  </style>
</head>

<body>

<header>
  <h2>📊 Statistiques Globales — HealthMonitor</h2>
</header>

<div class="content">
  <h3>Analyse des données enregistrées</h3>
  <p class="desc">
    Cette section présente les statistiques globales sur les mesures physiologiques collectées.<br>
    Vous pouvez observer les valeurs moyennes, extrêmes et la dispersion des mesures pour évaluer l’état global des patients.
  </p>

  <table>
    <tr>
      <th>Type</th>
      <th>Moyenne</th>
      <th>Min</th>
      <th>Max</th>
      <th>Écart-type</th>
      <th>Nb Mesures</th>
    </tr>

    <%
      List<String> types = new ArrayList<>();
      List<Double> moyennes = new ArrayList<>();
      List<Integer> nbMesures = new ArrayList<>();
      List<Double> valeurs = new ArrayList<>();
      List<String> typeMesures = new ArrayList<>();

      try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/healthmonitor?serverTimezone=UTC", "root", ""
        );
        Statement st = con.createStatement();

        // Statistiques globales
        String queryStats =
                "SELECT type, ROUND(AVG(valeur),2) AS moyenne, " +
                        "ROUND(MIN(valeur),2) AS min, ROUND(MAX(valeur),2) AS max, " +
                        "ROUND(STD(valeur),2) AS ecart_type, COUNT(*) AS nb " +
                        "FROM MesurePhysiologique GROUP BY type;";
        ResultSet rs = st.executeQuery(queryStats);

        while (rs.next()) {
          types.add(rs.getString("type"));
          moyennes.add(rs.getDouble("moyenne"));
          nbMesures.add(rs.getInt("nb"));
    %>
    <tr>
      <td><%= rs.getString("type") %></td>
      <td><%= rs.getDouble("moyenne") %></td>
      <td><%= rs.getDouble("min") %></td>
      <td><%= rs.getDouble("max") %></td>
      <td><%= rs.getDouble("ecart_type") %></td>
      <td><%= rs.getInt("nb") %></td>
    </tr>
    <%
      }

      // Récupération des mesures pour le graphique de dispersion
      String queryMesures = "SELECT type, valeur FROM MesurePhysiologique LIMIT 300;";
      ResultSet rs2 = st.executeQuery(queryMesures);
      while (rs2.next()) {
        typeMesures.add(rs2.getString("type"));
        valeurs.add(rs2.getDouble("valeur"));
      }

      con.close();

    } catch (Exception e) {
    %>
    <tr><td colspan="6" class="error">⚠️ Erreur : <%= e.getMessage() %></td></tr>
    <%
      }
    %>
  </table>

  <!-- Graphiques -->
  <div class="charts">
    <div class="chart-card">
      <canvas id="barChart"></canvas>
      <p class="chart-desc">📈 <b>Graphique à barres :</b> compare les moyennes des valeurs physiologiques pour chaque type de mesure (glucose, rythme cardiaque, etc.).</p>
    </div>

    <div class="chart-card">
      <canvas id="pieChart"></canvas>
      <p class="chart-desc">🟢 <b>Camembert :</b> illustre la répartition du nombre de mesures enregistrées pour chaque catégorie. Il permet de visualiser le volume de données par type.</p>
    </div>
  </div>

  <div class="charts">
    <div class="chart-card" style="width: 90%;">
      <canvas id="scatterChart"></canvas>
      <p class="chart-desc">
        🔬 <b>Nuage de points :</b> chaque point représente une mesure individuelle.<br>
        La <span style="color:#2bb673;font-weight:bold;">zone verte</span> correspond à la plage normale (70–100).<br>
        Les points <span style="color:red;font-weight:bold;">rouges</span> signalent les valeurs dangereuses.
      </p>
    </div>
  </div>

  <script>
    // Conversion Java → JS
    const types = [<% for (int i = 0; i < types.size(); i++) { %>"<%= types.get(i) %>"<%= (i < types.size()-1) ? "," : "" %><% } %>];
    const moyennes = [<% for (int i = 0; i < moyennes.size(); i++) { %><%= moyennes.get(i) %><%= (i < moyennes.size()-1) ? "," : "" %><% } %>];
    const nbMesures = [<% for (int i = 0; i < nbMesures.size(); i++) { %><%= nbMesures.get(i) %><%= (i < nbMesures.size()-1) ? "," : "" %><% } %>];
    const typeMesures = [<% for (int i = 0; i < typeMesures.size(); i++) { %>"<%= typeMesures.get(i) %>"<%= (i < typeMesures.size()-1) ? "," : "" %><% } %>];
    const valeurs = [<% for (int i = 0; i < valeurs.size(); i++) { %><%= valeurs.get(i) %><%= (i < valeurs.size()-1) ? "," : "" %><% } %>];

    // Bar chart
    new Chart(document.getElementById('barChart'), {
      type: 'bar',
      data: {
        labels: types,
        datasets: [{
          label: 'Moyenne des valeurs',
          data: moyennes,
          backgroundColor: ['#1e88e5', '#2bb673', '#f39c12']
        }]
      },
      options: {
        plugins: { legend: { display: false } },
        scales: { y: { beginAtZero: true } }
      }
    });

    // Pie chart (taille réduite)
    new Chart(document.getElementById('pieChart'), {
      type: 'pie',
      data: {
        labels: types,
        datasets: [{
          data: nbMesures,
          backgroundColor: ['#2bb673', '#1e88e5', '#f39c12']
        }]
      },
      options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: { legend: { position: 'bottom' } }
      }
    });

    // Scatter chart (nuage de points)
    const points = valeurs.map((v, i) => ({
      x: i,
      y: v,
      backgroundColor:
              (typeMesures[i] === 'Rythme cardiaque' && (v < 60 || v > 100)) ||
              (typeMesures[i] === 'Niveau de glucose' && (v < 70 || v > 100))
                      ? 'red'
                      : '#2bb673'
    }));

    new Chart(document.getElementById('scatterChart'), {
      type: 'scatter',
      data: {
        datasets: [{
          label: 'Mesures Patients',
          data: points,
          backgroundColor: points.map(p => p.backgroundColor),
          pointRadius: 5
        }]
      },
      options: {
        scales: {
          y: {
            title: { display: true, text: 'Valeur mesurée' },
            suggestedMin: 40,
            suggestedMax: 130,
            grid: { color: '#eee' }
          },
          x: { display: false }
        },
        plugins: {
          legend: { display: false },
          annotation: {
            annotations: {
              healthyZone: {
                type: 'box',
                yMin: 70,
                yMax: 100,
                backgroundColor: 'rgba(46,204,113,0.2)',
                borderWidth: 0
              }
            }
          }
        }
      }
    });
  </script>
</div>

<footer>
  © 2025 HealthMonitor — Visualisation et analyse des données de santé
</footer>

</body>
</html>
