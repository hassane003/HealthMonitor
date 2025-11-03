package com.healthmonitor.dao;
import com.healthmonitor.model.Patient;
import jakarta.persistence.EntityManager;
import java.util.List;
public class PatientDao {
    public void save(Patient p) {
        EntityManager em = JpaUtil.getEntityManager();
        em.getTransaction().begin();
        em.persist(p);
        em.getTransaction().commit();
        em.close();
    }
    public List<Patient> findAll() {
        EntityManager em = JpaUtil.getEntityManager();
        List<Patient> list = em.createQuery("SELECT p FROM Patient p", Patient.class).getResultList();
        em.close();
        return list;
    }
}

