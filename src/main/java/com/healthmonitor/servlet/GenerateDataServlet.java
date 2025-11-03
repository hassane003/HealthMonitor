package com.healthmonitor.servlet;

import com.healthmonitor.dao.MesureDao;
import com.healthmonitor.dao.PatientDao;
import com.healthmonitor.dao.CapteurDao;
import com.healthmonitor.model.MesurePhysiologique;
import com.healthmonitor.model.Patient;
import com.healthmonitor.model.Capteur;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Random;

@WebServlet("/generate")
public class GenerateDataServlet extends HttpServlet {

    private final MesureDao mesureDao = new MesureDao();
    private final PatientDao patientDao = new PatientDao();
    private final CapteurDao capteurDao = new CapteurDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/pages/generate.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // 🔹 Lecture du nombre de mesures à générer depuis le formulaire
        int count = 20; // valeur par défaut
        try {
            String countStr = req.getParameter("count");
            if (countStr != null && !countStr.isEmpty()) {
                count = Integer.parseInt(countStr);
            }
        } catch (NumberFormatException e) {
            count = 20;
        }

        List<Patient> patients = patientDao.findAll();
        List<Capteur> capteurs = capteurDao.findAll();

        if (patients.isEmpty() || capteurs.isEmpty()) {
            req.setAttribute("message", "⚠️ Aucun patient ou capteur trouvé. Ajoutez-les avant de générer les mesures.");
            req.getRequestDispatcher("/pages/generate.jsp").forward(req, resp);
            return;
        }

        Random random = new Random();
        int total = 0;

        for (Patient p : patients) {
            for (Capteur c : capteurs) {
                for (int i = 0; i < count; i++) {
                    double valeur;

                    switch (c.getType().toLowerCase()) {
                        case "température corporelle":
                        case "température":
                            valeur = 36.0 + random.nextDouble() * 2.0; // 36–38°C
                            break;
                        case "rythme cardiaque":
                            valeur = 60 + random.nextDouble() * 60; // 60–120 bpm
                            break;
                        case "tension artérielle":
                        case "tension":
                            valeur = 10 + random.nextDouble() * 6; // 10–16
                            break;
                        case "saturation en oxygène":
                            valeur = 90 + random.nextDouble() * 10; // 90–100%
                            break;
                        case "niveau de glucose":
                            valeur = 70 + random.nextDouble() * 80; // 70–150 mg/dL
                            break;
                        case "respiration":
                            valeur = 10 + random.nextDouble() * 10; // 10–20 cycles/min
                            break;
                        default:
                            valeur = random.nextDouble() * 100;
                            break;
                    }

                    MesurePhysiologique m = new MesurePhysiologique(
                            c.getType(),
                            valeur,
                            LocalDateTime.now(),
                            p
                    );
                    mesureDao.save(m);
                    total++;
                }
            }
        }

        req.setAttribute("message", "✅ " + total + " mesures générées pour " + patients.size() +
                " patients et " + capteurs.size() + " capteurs (" + count + " mesures/capteur).");
        req.getRequestDispatcher("/pages/generate.jsp").forward(req, resp);
    }
}
