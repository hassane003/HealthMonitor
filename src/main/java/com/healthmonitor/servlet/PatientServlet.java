package com.healthmonitor.servlet;

import com.healthmonitor.dao.PatientDao;
import com.healthmonitor.model.Patient;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/patients")
public class PatientServlet extends HttpServlet {
    private final PatientDao patientDao = new PatientDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Patient> patients = patientDao.findAll();
        req.setAttribute("patients", patients);
        req.getRequestDispatcher("/pages/patients.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String nom = req.getParameter("nom");
        int age = Integer.parseInt(req.getParameter("age"));
        String sexe = req.getParameter("sexe");

        Patient p = new Patient(nom, age, sexe);
        patientDao.save(p);

        resp.sendRedirect("patients");
    }
}
