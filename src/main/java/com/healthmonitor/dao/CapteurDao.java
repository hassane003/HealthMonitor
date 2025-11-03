package com.healthmonitor.dao;

import com.healthmonitor.model.Capteur;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import java.util.List;

public class CapteurDao {

    public void save(Capteur capteur) {
        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(capteur);
        em.getTransaction().commit();
        em.close();
    }

    public List<Capteur> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        TypedQuery<Capteur> query = em.createQuery("SELECT c FROM Capteur c", Capteur.class);
        List<Capteur> capteurs = query.getResultList();
        em.close();
        return capteurs;
    }
}
