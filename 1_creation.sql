-- =====================================================
-- PROJET CTF : CREATION DE LA BASE DE DONNEES
-- Fichier : 1_creation.sql
-- SGBD : MySQL 8.0
-- =====================================================

CREATE DATABASE IF NOT EXISTS CTF;
USE CTF;

-- 1. PARTICIPANT
CREATE TABLE Participant (
    id_participant VARCHAR(50),
    p_pseudo VARCHAR(50) NOT NULL,
    p_email VARCHAR(255) NOT NULL,
    p_mot_de_passe_hash VARCHAR(255) NOT NULL,
    p_date_inscription DATE NOT NULL,
    PRIMARY KEY (id_participant),
    UNIQUE (p_pseudo),
    UNIQUE (p_email)
);

-- 2. ORGANISATEUR
CREATE TABLE Organisateur (
    id_participant VARCHAR(50),
    PRIMARY KEY (id_participant),
    FOREIGN KEY (id_participant)
        REFERENCES Participant(id_participant)
);

-- 3. EQUIPE
CREATE TABLE Equipe (
    id_equipe VARCHAR(50),
    e_nomEquipe VARCHAR(50) NOT NULL,
    e_date_creation DATE NOT NULL,
    e_capitaine VARCHAR(50),
    PRIMARY KEY (id_equipe),
    FOREIGN KEY (e_capitaine)
        REFERENCES Participant(id_participant)
);

-- 4. JOUEUR
CREATE TABLE Joueur (
    id_participant VARCHAR(50),
    id_equipe VARCHAR(50),
    PRIMARY KEY (id_participant),
    FOREIGN KEY (id_participant)
        REFERENCES Participant(id_participant),
    FOREIGN KEY (id_equipe)
        REFERENCES Equipe(id_equipe)
);

-- 5. DOMAINE
CREATE TABLE Domaine (
    id_domaine VARCHAR(50),
    d_nom_domaine VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_domaine),
    UNIQUE (d_nom_domaine)
);

-- 6. EVENEMENT
CREATE TABLE Evenement (
    id_evenement VARCHAR(50),
    e_nom VARCHAR(100) NOT NULL,
    e_description TEXT,
    e_date_debut DATE NOT NULL,
    e_date_fin DATE NOT NULL,
    e_heure_debut TIME NOT NULL,
    e_heure_fin TIME NOT NULL,
    id_organisateur VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_evenement),
    FOREIGN KEY (id_organisateur)
        REFERENCES Organisateur(id_participant),
    CHECK (e_date_fin >= e_date_debut)
);

-- 7. EPREUVE
CREATE TABLE Epreuve (
    id_epreuve VARCHAR(50),
    e_titre VARCHAR(100) NOT NULL,
    e_enonce TEXT NOT NULL,
    e_difficulte VARCHAR(50) NOT NULL,
    e_nombrepoints INT NOT NULL,
    e_flaghash VARCHAR(255) NOT NULL,
    id_evenement VARCHAR(50) NOT NULL,
    id_organisateur VARCHAR(50) NOT NULL,
    id_domaine VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_epreuve),
    FOREIGN KEY (id_evenement)
        REFERENCES Evenement(id_evenement),
    FOREIGN KEY (id_organisateur)
        REFERENCES Organisateur(id_participant),
    FOREIGN KEY (id_domaine)
        REFERENCES Domaine(id_domaine),
    CHECK (e_nombrepoints >= 0)
);

-- 8. INDICE
CREATE TABLE Indice (
    id_indice VARCHAR(50),
    i_texte TEXT NOT NULL,
    i_coutpoints INT NOT NULL,
    id_epreuve VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_indice),
    FOREIGN KEY (id_epreuve)
        REFERENCES Epreuve(id_epreuve),
    CHECK (i_coutpoints >= 0)
);

-- 9. INSCRIPTION DES EQUIPES AUX EVENEMENTS
CREATE TABLE s_inscrit (
    id_equipe VARCHAR(50),
    id_evenement VARCHAR(50),
    date_inscription DATE NOT NULL,
    score_total INT NOT NULL DEFAULT 0,
    date_score DATE,
    PRIMARY KEY (id_equipe, id_evenement),
    FOREIGN KEY (id_equipe)
        REFERENCES Equipe(id_equipe),
    FOREIGN KEY (id_evenement)
        REFERENCES Evenement(id_evenement),
    CHECK (score_total >= 0)
);

-- 10. SOUMISSIONS DES JOUEURS
CREATE TABLE Soumet (
    id_participant VARCHAR(50),
    id_epreuve VARCHAR(50),
    s_date DATE NOT NULL,
    s_heure TIME NOT NULL,
    s_flag_propose VARCHAR(255) NOT NULL,
    s_resultat VARCHAR(50),
    PRIMARY KEY (id_participant, id_epreuve, s_date, s_heure),
    FOREIGN KEY (id_participant)
        REFERENCES Joueur(id_participant),
    FOREIGN KEY (id_epreuve)
        REFERENCES Epreuve(id_epreuve)
);

-- 11. VALIDATION DES EPREUVES PAR LES EQUIPES
CREATE TABLE Valide (
    id_equipe VARCHAR(50),
    id_epreuve VARCHAR(50),
    date_validation DATE NOT NULL,
    PRIMARY KEY (id_equipe, id_epreuve),
    FOREIGN KEY (id_equipe)
        REFERENCES Equipe(id_equipe),
    FOREIGN KEY (id_epreuve)
        REFERENCES Epreuve(id_epreuve)
);

-- 12. DISQUALIFICATION
CREATE TABLE Disqualifie (
    id_disqualification VARCHAR(50),
    id_participant VARCHAR(50) NOT NULL,
    id_equipe VARCHAR(50) NOT NULL,
    d_motif TEXT NOT NULL,
    date_disqualification DATE NOT NULL,
    PRIMARY KEY (id_disqualification),
    FOREIGN KEY (id_participant)
        REFERENCES Joueur(id_participant),
    FOREIGN KEY (id_equipe)
        REFERENCES Equipe(id_equipe)
);

-- 13. DEBLOCAGE DES INDICES
CREATE TABLE Debloque (
    id_equipe VARCHAR(50),
    id_indice VARCHAR(50),
    date_debloquage DATE NOT NULL,
    PRIMARY KEY (id_equipe, id_indice),
    FOREIGN KEY (id_equipe)
        REFERENCES Equipe(id_equipe),
    FOREIGN KEY (id_indice)
        REFERENCES Indice(id_indice)
);

-- FIN DU SCRIPT
