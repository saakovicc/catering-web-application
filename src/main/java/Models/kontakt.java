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
import java.util.Date;

/**
 *
 * @author marij_x4mgzup
 */
@Entity
@Table(name = "kontakt")

public class kontakt {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int ID;
    private String ImePrezime, Email, Telefon;
    private Date Datum;
    private String Tip;
    private int BrojOsoba;
    private String Poruka;

    public kontakt() {
    }

    public kontakt(int ID, String ImePrezime, String Email, String Telefon, Date Datum, String Tip, int BrojOsoba, String Poruka) {
        this.ID = ID;
        this.ImePrezime = ImePrezime;
        this.Email = Email;
        this.Telefon = Telefon;
        this.Datum = Datum;
        this.Tip = Tip;
        this.BrojOsoba = BrojOsoba;
        this.Poruka = Poruka;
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

    public String getEmail() {
        return Email;
    }

    public void setEmail(String Email) {
        this.Email = Email;
    }

    public String getTelefon() {
        return Telefon;
    }

    public void setTelefon(String Telefon) {
        this.Telefon = Telefon;
    }

    public Date getDatum() {
        return Datum;
    }

    public void setDatum(Date Datum) {
        this.Datum = Datum;
    }

    public String getTip() {
        return Tip;
    }

    public void setTip(String Tip) {
        this.Tip = Tip;
    }

    public int getBrojOsoba() {
        return BrojOsoba;
    }

    public void setBrojOsoba(int BrojOsoba) {
        this.BrojOsoba = BrojOsoba;
    }

    public String getPoruka() {
        return Poruka;
    }

    public void setPoruka(String Poruka) {
        this.Poruka = Poruka;
    }
}