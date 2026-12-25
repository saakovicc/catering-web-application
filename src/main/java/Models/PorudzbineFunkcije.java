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
public class PorudzbineFunkcije {
    public List<ulogovaniporudzbina> vratiUlogovaniPorudzbine() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from ulogovaniporudzbina", ulogovaniporudzbina.class).list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    public List<porudzbina> vratiPorudzbine() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from porudzbina", porudzbina.class).list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
    
    public void obrisiUlogovaniPorudzbina(int id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            ulogovaniporudzbina u = session.get(ulogovaniporudzbina.class, id);
            if (u != null) {
                session.remove(u);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            e.printStackTrace();
        }
    }
    
    public void obrisiPorudzbina(int id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            porudzbina p = session.get(porudzbina.class, id);
            if (p != null) {
                session.remove(p);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            e.printStackTrace();
        }
    }
}
