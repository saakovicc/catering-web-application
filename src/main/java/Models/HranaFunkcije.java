/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Models;

import java.util.List;
import org.hibernate.Session;
import org.hibernate.Transaction;

/**
 *
 * @author marij_x4mgzup
 */
public class HranaFunkcije {

    public List<hrana> vratiSvuHranu() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from hrana", hrana.class).list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public void dodajHranu(hrana jelo) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.save(jelo);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
    }

    public void obrisiHranu(int id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            hrana jelo = session.get(hrana.class, id);
            if (jelo != null) {
                session.remove(jelo);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
    }

    public hrana nadjiHranuoPoID(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(hrana.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public void izmeniHranu(hrana novoJelo) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.update(novoJelo);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
            e.printStackTrace();
        }
    }   
}