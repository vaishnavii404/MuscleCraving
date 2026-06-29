package com.musclecraving.dao;

import java.util.List;
import javax.persistence.EntityManager;

import com.musclecraving.model.Product;
import com.musclecraving.util.JPAUtil;

public class ProductDAO {

    public boolean addProduct(Product product) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            em.getTransaction().begin();
            em.persist(product);
            em.getTransaction().commit();
            return true;

        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            e.printStackTrace();
            return false;

        } finally {
            em.close();
        }
    }

    public List<Product> getAllProducts() {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            return em.createQuery("FROM Product", Product.class)
                    .getResultList();

        } finally {
            em.close();
        }
    }

    public Product getProductById(int id) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            return em.find(Product.class, id);

        } finally {
            em.close();
        }
    }

    public List<Product> getByCategory(String category) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            return em.createQuery(
                    "FROM Product p WHERE LOWER(TRIM(p.category)) = LOWER(TRIM(:cat))",
                    Product.class)
                    .setParameter("cat", category)
                    .getResultList();

        } finally {
            em.close();
        }
    }

    public boolean updateProduct(Product product) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            em.getTransaction().begin();
            em.merge(product);
            em.getTransaction().commit();
            return true;

        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            e.printStackTrace();
            return false;

        } finally {
            em.close();
        }
    }

    public boolean deleteProduct(int id) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            em.getTransaction().begin();

            Product product = em.find(Product.class, id);

            if (product != null) {
                em.remove(product);
            }

            em.getTransaction().commit();
            return true;

        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            e.printStackTrace();
            return false;

        } finally {
            em.close();
        }
    }
}