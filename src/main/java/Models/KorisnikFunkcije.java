/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Models;

import java.util.List;
import org.hibernate.query.Query;
import org.hibernate.Session;
import org.hibernate.Transaction;

/**
 *
 * @author marij_x4mgzup
 */
public class KorisnikFunkcije {

    public void registrujKorisnika(korisnik korisnik) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            korisnik.setUloga("korisnik");
            korisnik.setBodovi(0);
            session.save(korisnik);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) {
                transaction.rollback();
            }
            e.printStackTrace();
        }
    }

    public korisnik prijava(String email, String lozinka) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM korisnik WHERE Email = :email AND Lozinka = :lozinka";
            Query<korisnik> query = session.createQuery(hql, korisnik.class);
            query.setParameter("email", email);
            query.setParameter("lozinka", lozinka);
            return query.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public korisnik findByEmail(String email) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            String hql = "FROM korisnik WHERE Email = :email";
            Query<korisnik> query = session.createQuery(hql, korisnik.class);
            query.setParameter("email", email);
            return query.uniqueResult();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<korisnik> vratiSveKorisnike() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.createQuery("from korisnik", korisnik.class).list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public void obrisiKorisnika(int id) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            korisnik k = session.get(korisnik.class, id);
            if (k != null) {
                session.remove(k);
            }
            tx.commit();
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            e.printStackTrace();
        }
    }

    public korisnik nadjiPoID(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(korisnik.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public void izmeniKorisnika(korisnik k) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.update(k);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            e.printStackTrace();
        }
    }
    
    public boolean azurirajBodove(String Email, int noviBrojBodova) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();

            String hql = "FROM korisnik WHERE Email = :Email";
            Query<korisnik> query = session.createQuery(hql, korisnik.class);
            query.setParameter("Email", Email);
            korisnik korisnik = query.uniqueResult();

            if (korisnik != null) {
                korisnik.setBodovi(noviBrojBodova); 
                session.update(korisnik);
                tx.commit();
                return true;
            } else {
                return false;
            }
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            e.printStackTrace();
            return false;
        }
    }
}