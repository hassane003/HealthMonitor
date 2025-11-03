package com.healthmonitor.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
public class MesurePhysiologique {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    private String type;
    private double valeur;
    private LocalDateTime dateMesure;

    @ManyToOne
    @JoinColumn(name = "patient_id")
    private Patient patient;

    public MesurePhysiologique() {}

    public MesurePhysiologique(String type, double valeur, LocalDateTime dateMesure, Patient patient) {
        this.type = type;
        this.valeur = valeur;
        this.dateMesure = dateMesure;
        this.patient = patient;
    }

    public Long getId() { return id; }
    public String getType() { return type; }
    public void setType(String type) { this.type = type; }
    public double getValeur() { return valeur; }
    public void setValeur(double valeur) { this.valeur = valeur; }
    public LocalDateTime getDateMesure() { return dateMesure; }
    public void setDateMesure(LocalDateTime dateMesure) { this.dateMesure = dateMesure; }
    public Patient getPatient() { return patient; }
    public void setPatient(Patient patient) { this.patient = patient; }
}
