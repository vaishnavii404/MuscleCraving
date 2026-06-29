package com.musclecraving.dao;

import java.util.List;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;

import com.musclecraving.model.OrderItem;

public class OrderItemDAO {

    private static EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("musclecravingPU");

    public static void saveOrderItem(OrderItem item) {

        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();

        em.persist(item);

        em.getTransaction().commit();
        em.close();
    }
    
    public static List<OrderItem> getItemsByOrderId(int orderId) {

        EntityManager em = emf.createEntityManager();

        List<OrderItem> list = em.createQuery(
                "from OrderItem where orderId=:oid",
                OrderItem.class
        )
        .setParameter("oid", orderId)
        .getResultList();

        em.close();
        return list;
    }
}