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
@Table(name = "hrana")

public class hrana {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int ID;
    private String Naziv, Opis;
    private double Cena;
    private String Slika, Kategorija;

    public hrana() {
    }

    public hrana(int ID, String Naziv, String Opis, double Cena, String Slika, String Kategorija) {
        this.ID = ID;
        this.Naziv = Naziv;
        this.Opis = Opis;
        this.Cena = Cena;
        this.Slika = Slika;
        this.Kategorija = Kategorija;
    }

    public int getID() {
        return ID;
    }

    public void setID(int ID) {
        this.ID = ID;
    }

    public String getNaziv() {
        return Naziv;
    }

    public void setNaziv(String Naziv) {
        this.Naziv = Naziv;
    }

    public String getOpis() {
        return Opis;
    }

    public void setOpis(String Opis) {
        this.Opis = Opis;
    }

    public double getCena() {
        return Cena;
    }

    public void setCena(double Cena) {
        this.Cena = Cena;
    }

    public String getSlika() {
        return Slika;
    }

    public void setSlika(String Slika) {
        this.Slika = Slika;
    }

    public String getKategorija() {
        return Kategorija;
    }

    public void setKategorija(String Kategorija) {
        this.Kategorija = Kategorija;
    }
}