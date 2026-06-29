package com.musclecraving.dao;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import com.musclecraving.model.Contact;

public class ContactDAO {

    private static EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("musclecravingPU");

    public boolean saveContact(Contact contact) {
        EntityManager em = emf.createEntityManager();

        try {
            em.getTransaction().begin();
            em.persist(contact);
            em.getTransaction().commit();
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            em.getTransaction().rollback();
            return false;
        } finally {
            em.close();
        }
    }
}