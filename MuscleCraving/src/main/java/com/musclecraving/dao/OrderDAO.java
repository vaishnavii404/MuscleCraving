package com.musclecraving.dao;

import java.util.List;
import javax.persistence.EntityManager;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import com.musclecraving.model.Order;

public class OrderDAO {

    private static EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("musclecravingPU");

    public static Order saveOrder(Order order) {

        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();

        em.persist(order);

        em.getTransaction().commit();
        em.close();

        return order;
    }
    
    public static List<Order> getAllOrders() {

        EntityManager em = emf.createEntityManager();

        List<Order> list = em.createQuery(
                "from Order o order by o.orderDate desc",
                Order.class
        ).getResultList();

        em.close();

        return list;
    }
    
    public static void updateStatus(int orderId, String status) {

        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();

        Order order = em.find(Order.class, orderId);

        if (order != null) {
            order.setStatus(status);
            em.merge(order);
        }

        em.getTransaction().commit();
        em.close();
    }
    
    public static long getTotalOrders() {

        EntityManager em = emf.createEntityManager();

        long count = em.createQuery(
                "SELECT COUNT(o) FROM Order o",
                Long.class)
                .getSingleResult();

        em.close();

        return count;
    }
    
    public static long getPendingOrders() {

        EntityManager em = emf.createEntityManager();

        long count = em.createQuery(
                "SELECT COUNT(o) FROM Order o WHERE o.status='Pending'",
                Long.class)
                .getSingleResult();

        em.close();

        return count;
    }
    
    public static long getTotalRevenue() {

        EntityManager em = emf.createEntityManager();

        Long revenue = em.createQuery(
                "SELECT SUM(o.totalAmount) FROM Order o",
                Long.class)
                .getSingleResult();

        em.close();

        return revenue == null ? 0 : revenue;
    }
}