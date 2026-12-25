/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Models;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/**
 *
 * @author marij_x4mgzup
 */
@Entity
@Table(name = "ulogovaniporudzbina")

public class ulogovaniporudzbina {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int ID;
    private int KorisnikID;
    private String NarucenaHrana;
    private double UkupnaCena;

    public ulogovaniporudzbina() {
    }

    public ulogovaniporudzbina(int ID, int KorisnikID, String NarucenaHrana, double UkupnaCena) {
        this.ID = ID;
        this.KorisnikID = KorisnikID;
        this.NarucenaHrana = NarucenaHrana;
        this.UkupnaCena = UkupnaCena;
    }

    public int getID() {
        return ID;
    }

    public void setID(int ID) {
        this.ID = ID;
    }

    public int getKorisnikID() {
        return KorisnikID;
    }

    public void setKorisnikID(int KorisnikID) {
        this.KorisnikID = KorisnikID;
    }

    public String getNarucenaHrana() {
        return NarucenaHrana;
    }

    public void setNarucenaHrana(String NarucenaHrana) {
        this.NarucenaHrana = NarucenaHrana;
    }

    public double getUkupnaCena() {
        return UkupnaCena;
    }

    public void setUkupnaCena(double UkupnaCena) {
        this.UkupnaCena = UkupnaCena;
    }
}