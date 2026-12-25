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
@Table(name = "korisnik")

public class korisnik {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int ID;
    private String ImePrezime, Adresa, Email, Lozinka, Telefon;
    private int Bodovi;
    private String Uloga;

    public korisnik() {
    }

    public korisnik(int ID, String ImePrezime, String Adresa, String Email, String Lozinka, String Telefon, int Bodovi, String Uloga) {
        this.ID = ID;
        this.ImePrezime = ImePrezime;
        this.Adresa = Adresa;
        this.Email = Email;
        this.Lozinka = Lozinka;
        this.Telefon = Telefon;
        this.Bodovi = Bodovi;
        this.Uloga = Uloga;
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

    public String getEmail() {
        return Email;
    }

    public void setEmail(String Email) {
        this.Email = Email;
    }

    public String getLozinka() {
        return Lozinka;
    }

    public void setLozinka(String Lozinka) {
        this.Lozinka = Lozinka;
    }

    public String getTelefon() {
        return Telefon;
    }

    public void setTelefon(String Telefon) {
        this.Telefon = Telefon;
    }

    public int getBodovi() {
        return Bodovi;
    }

    public void setBodovi(int Bodovi) {
        this.Bodovi = Bodovi;
    }

    public String getUloga() {
        return Uloga;
    }

    public void setUloga(String Uloga) {
        this.Uloga = Uloga;
    }
}