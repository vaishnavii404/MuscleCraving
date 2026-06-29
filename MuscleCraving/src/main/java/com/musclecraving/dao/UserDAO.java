package com.musclecraving.dao;

import javax.persistence.EntityManager;
import java.util.List;
import javax.persistence.TypedQuery;

import com.musclecraving.model.User;
import com.musclecraving.util.JPAUtil;

public class UserDAO {

    public boolean saveUser(User user) {
        try {
            EntityManager em = JPAUtil.getEntityManager();

            em.getTransaction().begin();
            em.persist(user);
            em.getTransaction().commit();

            em.close();
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    public User loginUser(String username, String password) {
        try {
        	
       
        	
            EntityManager em = JPAUtil.getEntityManager();

            TypedQuery<User> query = em.createQuery(
                "SELECT u FROM User u WHERE u.username=:username AND u.password=:password",
                User.class
            );

            query.setParameter("username", username);
            query.setParameter("password", password);

            User user = query.getSingleResult();

            em.close();
            return user;

        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    
    public List<User> getAllUsers() {

        EntityManager em = JPAUtil.getEntityManager();

        List<User> users =
                em.createQuery("FROM User", User.class)
                .getResultList();

        em.close();

        return users;
    }
    
    
    public boolean deleteUser(int id) {

        try {

            EntityManager em = JPAUtil.getEntityManager();

            em.getTransaction().begin();

            User user = em.find(User.class, id);

            if (user != null &&
                !"admin".equalsIgnoreCase(user.getRole())) {

                em.remove(user);
            }

            em.getTransaction().commit();

            em.close();

            return true;

        } catch (Exception e) {

            e.printStackTrace();

            return false;
        }
    }
    
    
    public long getTotalUsers() {

        EntityManager em = JPAUtil.getEntityManager();

        long count = em.createQuery(
                "SELECT COUNT(u) FROM User u",
                Long.class)
                .getSingleResult();

        em.close();

        return count;
    }
    
    
}