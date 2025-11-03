<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.sql.*" %>
<html>
<head>
    <title>Patients à Risque - HealthMonitor</title>
    <style>
        :root {
            --primary: #2bb673;
            --secondary: #1e88e5;
            --light: #f4f9f6;
            --danger: #e53935;
            --warning: #ffa000;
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

        header h2 {
            margin: 0;
            font-size: 1.8em;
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
            color: var(--danger);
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

        .danger { color: var(--danger); font-weight: bold; }
        .warn { color: var(--warning); font-weight: bold; }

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
    <h2>🧠 Patients à Risque — HealthMonitor</h2>
</header>

<div class="content">
    <h3>Liste des Patients présentant des anomalies</h3>
    <p class="desc">
        Cette page affiche automatiquement les patients dont les mesures physiologiques dépassent les seuils normaux.<br>
        <b>Exemples :</b> Rythme cardiaque > 100 bpm (tachycardie), glucose < 70 ou > 100 mg/dL (hypo/hyperglycémie).
    </p>

    <table>
        <tr>
            <th>ID</th>
            <th>Nom</th>
            <th>Âge</th>
            <th>Sexe</th>
            <th>Type de Mesure</th>
            <th>Valeur</th>
            <th>Observation</th>
        </tr>

        <%
            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/healthmonitor?serverTimezone=UTC", "root", "");

                Statement st = con.createStatement();
                String query =
                        "SELECT p.id, p.nom, p.age, p.sexe, m.type, m.valeur " +
                                "FROM MesurePhysiologique m JOIN Patient p ON m.patient_id = p.id " +
                                "WHERE (m.type = 'Rythme cardiaque' AND m.valeur > 100) " +
                                "OR (m.type = 'Niveau de glucose' AND (m.valeur > 100 OR m.valeur < 70)) " +
                                "ORDER BY m.valeur DESC;";

                ResultSet rs = st.executeQuery(query);
                boolean found = false;

                while (rs.next()) {
                    found = true;
                    String type = rs.getString("type");
                    double valeur = rs.getDouble("valeur");
                    String obs = "";
                    String css = "";

                    if (type.equals("Rythme cardiaque") && valeur > 100) {
                        obs = "Tachycardie (rythme élevé)";
                        css = "danger";
                    } else if (type.equals("Niveau de glucose") && valeur > 100) {
                        obs = "Hyperglycémie (sucre élevé)";
                        css = "warn";
                    } else if (type.equals("Niveau de glucose") && valeur < 70) {
                        obs = "Hypoglycémie (sucre bas)";
                        css = "danger";
                    }
        %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("nom") %></td>
            <td><%= rs.getInt("age") %></td>
            <td><%= rs.getString("sexe") %></td>
            <td><%= type %></td>
            <td><%= valeur %></td>
            <td class="<%= css %>"><%= obs %></td>
        </tr>
        <%
            }
            if (!found) {
        %>
        <tr><td colspan="7" style="text-align:center;">Aucun patient à risque détecté 🩺</td></tr>
        <%
                }
                con.close();
            } catch (Exception e) {
                out.println("<tr><td colspan='7'>Erreur : " + e.getMessage() + "</td></tr>");
            }
        %>
    </table>
</div>

<footer>© 2025 HealthMonitor - Analyse automatique des mesures physiologiques</footer>

</body>
</html>
