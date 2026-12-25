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
public class ZavrsiPorudzbinu {

    public boolean sacuvajPorudzbinu(int korisnikID, List<Korpa> korpa) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();

            StringBuilder porucenaJela = new StringBuilder();
            double ukupnaCena = 0.0;

            for (Korpa k : korpa) {
                hrana h = session.get(hrana.class, k.getID());
                if (h != null) {
                    porucenaJela.append(h.getNaziv()).append(", ");
                    ukupnaCena += h.getCena() * k.getKolicina();
                }
            }

            if (porucenaJela.length() > 0) {
                porucenaJela.setLength(porucenaJela.length() - 2);
            }

            ulogovaniporudzbina u = new ulogovaniporudzbina();
            u.setKorisnikID(korisnikID);
            u.setNarucenaHrana(porucenaJela.toString());
            u.setUkupnaCena((float) ukupnaCena);

            session.save(u);
            tx.commit();
            return true;
        } catch (Exception e) {
            if (tx != null) {
                tx.rollback();
            }
            e.printStackTrace();
            return false;
        }
    }

    public boolean sacuvajPorudzbinuIzlogovani(String imePrezime, String telefon, String adresa, List<Korpa> korpa) {
        Transaction tx = null;
        Session session = null;

        try {
            session = HibernateUtil.getSessionFactory().openSession();
            tx = session.beginTransaction();

            StringBuilder porucenaJela = new StringBuilder();
            double ukupnaCena = 0.0;

            for (Korpa k : korpa) {
                hrana h = session.get(hrana.class, k.getID());
                if (h != null) {
                    porucenaJela.append(h.getNaziv()).append(", ");
                    ukupnaCena += h.getCena() * k.getKolicina();
                }
            }

            if (porucenaJela.length() > 0) {
                porucenaJela.setLength(porucenaJela.length() - 2);
            }

            porudzbina p = new porudzbina();
            p.setAdresa(adresa);
            p.setNarucenaHrana(porucenaJela.toString());
            p.setUkupnaCena((float) ukupnaCena);
            p.setImePrezime(imePrezime);
            p.setTelefon(telefon);

            session.save(p);
            tx.commit();
            return true;

        } catch (Exception e) {
            if (tx != null && tx.isActive()) {
                try {
                    tx.rollback();
                } catch (Exception ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
            return false;

        } finally {
            if (session != null && session.isOpen()) {
                session.close();
            }
        }
    }
}