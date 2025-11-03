package com.healthmonitor.model;

import jakarta.persistence.*;
import java.util.List;

@Entity
public class Patient {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String nom;
    private int age;
    private String sexe;

    @OneToMany(mappedBy = "patient", cascade = CascadeType.ALL)
    private List<MesurePhysiologique> mesures;

    public Patient() {}

    public Patient(String nom, int age, String sexe) {
        this.nom = nom;
        this.age = age;
        this.sexe = sexe;
    }

    public Long getId() {
        return id;
    }

    public String getNom() {
        return nom;
    }

    public void setNom(String nom) {
        this.nom = nom;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getSexe() {
        return sexe;
    }

    public void setSexe(String sexe) {
        this.sexe = sexe;
    }

    public List<MesurePhysiologique> getMesures() {
        return mesures;
    }

    public void setMesures(List<MesurePhysiologique> mesures) {
        this.mesures = mesures;
    }
}
