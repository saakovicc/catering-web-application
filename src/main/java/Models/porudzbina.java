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
@Table(name = "porudzbina")

public class porudzbina {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int ID;
    private String ImePrezime, Adresa, Telefon, NarucenaHrana;
    private double UkupnaCena;

    public porudzbina() {
    }

    public porudzbina(int ID, String ImePrezime, String Adresa, String Telefon, String NarucenaHrana, double UkupnaCena) {
        this.ID = ID;
        this.ImePrezime = ImePrezime;
        this.Adresa = Adresa;
        this.Telefon = Telefon;
        this.NarucenaHrana = NarucenaHrana;
        this.UkupnaCena = UkupnaCena;
    }

    public int getID() {
        return ID;
    }

    public void setID(int ID) {
        this.ID = ID;
    }

    public String getImePrezime() {
        return ImePrezime;
    }

    public void setImePrezime(String ImePrezime) {
        this.ImePrezime = ImePrezime;
    }

    public String getAdresa() {
        return Adresa;
    }

    public void setAdresa(String Adresa) {
        this.Adresa = Adresa;
    }

    public String getTelefon() {
        return Telefon;
    }

    public void setTelefon(String Telefon) {
        this.Telefon = Telefon;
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