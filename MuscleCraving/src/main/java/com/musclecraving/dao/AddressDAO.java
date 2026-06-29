package com.musclecraving.dao;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Persistence;
import java.util.List;

import com.musclecraving.model.Address;

public class AddressDAO {

    private static EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("musclecravingPU");

    public static void saveOrUpdateAddress(Address address) {

        EntityManager em = emf.createEntityManager();
        em.getTransaction().begin();

        List<Address> existing = em.createQuery(
                "from Address where userId=:uid", Address.class)
                .setParameter("uid", address.getUserId())
                .getResultList();

        if (!existing.isEmpty()) {
            Address a = existing.get(0);

            a.setFullName(address.getFullName());
            a.setMobile(address.getMobile());
            a.setHouse(address.getHouse());
            a.setStreet(address.getStreet());
            a.setCity(address.getCity());
            a.setPincode(address.getPincode());
            a.setLandmark(address.getLandmark());

            em.merge(a);
        } else {
            em.persist(address);
        }

        em.getTransaction().commit();
        em.close();
    }

    public static Address getAddressByUserId(int userId) {
        EntityManager em = emf.createEntityManager();

        List<Address> list = em.createQuery(
                "from Address where userId=:uid", Address.class)
                .setParameter("uid", userId)
                .getResultList();

        em.close();

        return list.isEmpty() ? null : list.get(0);
    }
}