package com.healthmonitor.dao;

import com.healthmonitor.model.MesurePhysiologique;
import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import java.util.List;

public class MesureDao {

    public void save(MesurePhysiologique m) {
        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(m);
        em.getTransaction().commit();
        em.close();
    }

    public List<MesurePhysiologique> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        TypedQuery<MesurePhysiologique> query =
                em.createQuery("SELECT m FROM MesurePhysiologique m", MesurePhysiologique.class);
        List<MesurePhysiologique> mesures = query.getResultList();
        em.close();
        return mesures;
    }
}
