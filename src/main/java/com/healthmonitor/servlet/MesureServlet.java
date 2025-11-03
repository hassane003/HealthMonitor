package com.healthmonitor.servlet;

import com.healthmonitor.dao.MesureDao;
import com.healthmonitor.dao.PatientDao;
import com.healthmonitor.model.MesurePhysiologique;
import com.healthmonitor.model.Patient;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.util.List;

@WebServlet("/mesures")
public class MesureServlet extends HttpServlet {

    private final MesureDao mesureDao = new MesureDao();
    private final PatientDao patientDao = new PatientDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Charger patients et mesures
        List<Patient> patients = patientDao.findAll();
        List<MesurePhysiologique> mesures = mesureDao.findAll();

        req.setAttribute("patients", patients);
        req.setAttribute("mesures", mesures);
        req.getRequestDispatcher("/pages/mesures.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Long patientId = Long.parseLong(req.getParameter("patientId"));
        String type = req.getParameter("type");
        double valeur = Double.parseDouble(req.getParameter("valeur"));

        Patient patient = patientDao.findAll().stream()
                .filter(p -> p.getId().equals(patientId))
                .findFirst().orElse(null);

        if (patient != null) {
            MesurePhysiologique m = new MesurePhysiologique(type, valeur, LocalDateTime.now(), patient);
            mesureDao.save(m);
        }

        resp.sendRedirect("mesures");
    }
}
