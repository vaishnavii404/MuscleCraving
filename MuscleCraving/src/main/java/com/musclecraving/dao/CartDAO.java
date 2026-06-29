package com.musclecraving.dao;

import java.util.List;

import javax.persistence.EntityManager;

import com.musclecraving.model.Cart;
import com.musclecraving.util.JPAUtil;

public class CartDAO {

    public static void saveOrUpdateCart(Cart cart) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            em.getTransaction().begin();

            List<Cart> existing = em.createQuery(
                    "FROM Cart c WHERE c.userId = :uid AND c.productId = :pid",
                    Cart.class)
                    .setParameter("uid", cart.getUserId())
                    .setParameter("pid", cart.getProductId())
                    .getResultList();

            if (!existing.isEmpty()) {
                Cart oldCart = existing.get(0);
                oldCart.setQuantity(oldCart.getQuantity() + cart.getQuantity());
                em.merge(oldCart);
            } else {
                em.persist(cart);
            }

            em.getTransaction().commit();

        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            e.printStackTrace();

        } finally {
            em.close();
        }
    }

    public static void decreaseCartQuantity(int userId, int productId) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            em.getTransaction().begin();

            List<Cart> existing = em.createQuery(
                    "FROM Cart c WHERE c.userId = :uid AND c.productId = :pid",
                    Cart.class)
                    .setParameter("uid", userId)
                    .setParameter("pid", productId)
                    .getResultList();

            if (!existing.isEmpty()) {
                Cart cart = existing.get(0);

                if (cart.getQuantity() > 1) {
                    cart.setQuantity(cart.getQuantity() - 1);
                    em.merge(cart);
                } else {
                    em.remove(cart);
                }
            }

            em.getTransaction().commit();

        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            e.printStackTrace();

        } finally {
            em.close();
        }
    }

    public static List<Cart> getCartByUserId(int userId) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            return em.createQuery(
                    "FROM Cart c WHERE c.userId = :uid",
                    Cart.class)
                    .setParameter("uid", userId)
                    .getResultList();

        } finally {
            em.close();
        }
    }

    public static void removeCartItem(int cartId, int userId) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            em.getTransaction().begin();

            Cart cart = em.find(Cart.class, cartId);

            if (cart != null && cart.getUserId() == userId) {
                em.remove(cart);
            }

            em.getTransaction().commit();

        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            e.printStackTrace();

        } finally {
            em.close();
        }
    }

    public static void clearCartByUserId(int userId) {
        EntityManager em = JPAUtil.getEntityManager();

        try {
            em.getTransaction().begin();

            em.createQuery("DELETE FROM Cart c WHERE c.userId = :uid")
                    .setParameter("uid", userId)
                    .executeUpdate();

            em.getTransaction().commit();

        } catch (Exception e) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            e.printStackTrace();

        } finally {
            em.close();
        }
    }
}