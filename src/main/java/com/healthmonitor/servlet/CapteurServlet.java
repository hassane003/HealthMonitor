package com.healthmonitor.servlet;

import com.healthmonitor.dao.CapteurDao;
import com.healthmonitor.model.Capteur;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/capteurs")
public class CapteurServlet extends HttpServlet {
    private final CapteurDao capteurDao = new CapteurDao();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // Récupérer la liste des capteurs depuis la BD
        List<Capteur> capteurs = capteurDao.findAll();
        req.setAttribute("capteurs", capteurs);
        req.getRequestDispatcher("/pages/capteurs.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String nom = req.getParameter("nom");
        String type = req.getParameter("type");
        String unite = req.getParameter("unite");

        Capteur c = new Capteur(nom, type, unite);
        capteurDao.save(c);

        // Recharger la liste après insertion
        resp.sendRedirect("capteurs");
    }
}
