<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>HealthMonitor - Gestion des Capteurs</title>
    <style>
        :root {
            --primary: #1e88e5;
            --secondary: #2bb673;
            --background: #f4f7f9;
            --white: #ffffff;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 30px;
            background-color: var(--background);
            color: #2c3e50;
        }

        h2 {
            color: var(--primary);
            margin-bottom: 20px;
            text-align: center;
            font-size: 1.9em;
        }

        .container {
            display: flex;
            justify-content: center;
            align-items: flex-start;
            gap: 40px;
            flex-wrap: wrap;
        }

        .card {
            background: var(--white);
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            width: 400px;
        }

        label {
            font-weight: 600;
            display: block;
            margin-bottom: 6px;
        }

        input[type="text"], select {
            width: 100%;
            padding: 10px;
            margin-bottom: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 0.95em;
        }

        select:disabled {
            background-color: #eef2f5;
            color: #555;
        }

        button {
            background-color: var(--primary);
            color: white;
            border: none;
            padding: 10px 14px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: 600;
            transition: background 0.2s;
        }

        button:hover {
            background-color: #1565c0;
        }

        table {
            width: 800px;
            border-collapse: collapse;
            margin-top: 20px;
            background: var(--white);
            box-shadow: 0 3px 8px rgba(0,0,0,0.1);
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 10px 12px;
            border-bottom: 1px solid #eaeaea;
            text-align: left;
        }

        th {
            background-color: var(--secondary);
            color: white;
        }

        tr:nth-child(even) { background-color: #f9f9f9; }
        tr:hover { background-color: #eef8f1; }

        .subtitle {
            color: #555;
            text-align: center;
            margin-top: 30px;
            font-size: 1.1em;
        }
    </style>
</head>
<body>

<h2> Gestion des Capteurs</h2>

<div class="container">
    <!-- Formulaire -->
    <div class="card">
        <form action="capteurs" method="post">
            <label>Nom :</label>
            <input type="text" name="nom" placeholder="ex : Capteur Rythme Cardiaque" required>

            <label>Type :</label>
            <select id="typeCapteur" name="type" required>
                <option value="" disabled selected>-- Sélectionnez un type --</option>
                <option value="Rythme cardiaque">Rythme cardiaque</option>
                <option value="Température corporelle">Température corporelle</option>
                <option value="Tension artérielle">Tension artérielle</option>
                <option value="Saturation en oxygène">Saturation en oxygène (SpO₂)</option>
                <option value="Niveau de glucose">Niveau de glucose</option>
                <option value="Respiration">Fréquence respiratoire</option>
                <option value="ECG">Électrocardiogramme (ECG)</option>
                <option value="Mouvement">Capteur de mouvement</option>
                <option value="Sommeil">Capteur de sommeil</option>
            </select>

            <label>Unité :</label>
            <input type="text" id="unite" name="unite" placeholder="Auto-remplie selon le type" readonly required>

            <button type="submit">💾 Enregistrer</button>
        </form>
    </div>

    <!-- Tableau -->
    <div>
        <h3 class="subtitle">📋 Liste des Capteurs</h3>
        <table>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Type</th>
                <th>Unité</th>
            </tr>

            <c:choose>
                <c:when test="${not empty capteurs}">
                    <c:forEach var="c" items="${capteurs}">
                        <tr>
                            <td>${c.id}</td>
                            <td>${c.nom}</td>
                            <td>${c.type}</td>
                            <td>${c.unite}</td>
                        </tr>
                    </c:forEach>
                </c:when>
                <c:otherwise>
                    <tr><td colspan="4" style="text-align:center;">Aucun capteur enregistré</td></tr>
                </c:otherwise>
            </c:choose>
        </table>
    </div>
</div>

<script>
    // 🎯 Remplissage automatique Type → Unité
    const typeSelect = document.getElementById("typeCapteur");
    const uniteInput = document.getElementById("unite");

    const correspondances = {
        "Rythme cardiaque": "bpm",
        "Température corporelle": "°C",
        "Tension artérielle": "mmHg",
        "Saturation en oxygène": "%",
        "Niveau de glucose": "mg/dL",
        "Respiration": "cycles/min",
        "ECG": "mV",
        "Mouvement": "g",
        "Sommeil": "%"
    };

    typeSelect.addEventListener("change", function() {
        uniteInput.value = correspondances[this.value] || "";
    });
</script>

</body>
</html>
