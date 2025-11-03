package com.healthmonitor.model;

import jakarta.persistence.*;

@Entity
public class Capteur {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nom;
    private String type;
    private String unite;

    public Capteur() {}

    public Capteur(String nom, String type, String unite) {
        this.nom = nom;
        this.type = type;
        this.unite = unite;
    }

    public Long getId() { return id; }
    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public String getUnite() { return unite; }
    public void setUnite(String unite) { this.unite = unite; }
}
