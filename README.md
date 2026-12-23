
# Projet Base de Données – Sujet 1 : CTF

## 1. Présentation du projet

Ce projet consiste à concevoir une base de données pour une plateforme de CTF (*Capture The Flag*), une compétition de cybersécurité dans laquelle plusieurs équipes s'affrontent en résolvant des épreuves afin de gagner des points.

L'objectif est de permettre la gestion des participants, des équipes, des événements, des épreuves, des domaines de cybersécurité, des indices et des soumissions.

## 2. Présentation du MCD

Le Modèle Conceptuel de Données (MCD) a été réalisé avec le logiciel Looping en utilisant la méthode MERISE.

Il représente les différentes entités de la plateforme, leurs attributs, leurs identifiants ainsi que les associations et leurs cardinalités.

### Les principales entités

- **PARTICIPANT** : contient les informations des utilisateurs (pseudo, email, mot de passe haché et date d'inscription).
- **JOUEUR** : représente les participants qui prennent part aux compétitions.
- **ORGANISATEUR** : représente les participants chargés de créer et gérer les événements et les épreuves.
- **EQUIPE** : représente les groupes de joueurs participant aux événements.
- **EVENEMENT** : contient les informations relatives aux compétitions organisées.
- **EPREUVE** : représente les défis proposés pendant les événements.
- **DOMAINE** : permet de classer les épreuves selon leur domaine de cybersécurité.
- **INDICE** : contient les aides disponibles pour résoudre les épreuves.

## 3. Les principales associations

Le MCD comporte plusieurs associations permettant de représenter les relations entre les entités :

- Les joueurs peuvent appartenir à des équipes.
- Un joueur peut créer une équipe et en devenir le capitaine.
- Les organisateurs peuvent créer des événements et des épreuves.
- Les équipes peuvent s'inscrire à plusieurs événements.
- Un événement propose plusieurs épreuves.
- Chaque épreuve appartient à un domaine de cybersécurité.
- Les joueurs peuvent soumettre des réponses aux épreuves.
- Les équipes peuvent débloquer des indices pour obtenir de l'aide.

Des informations complémentaires sont également conservées, comme les dates d'inscription, les résultats des soumissions, les validations et les éventuelles disqualifications.

## 4. Choix de modélisation

Une spécialisation de l'entité PARTICIPANT a été utilisée afin de distinguer deux catégories d'utilisateurs : JOUEUR et ORGANISATEUR.

Cette spécialisation permet de regrouper les informations communes dans une seule entité tout en distinguant les rôles des participants.

Les soumissions permettent de conserver les différentes tentatives effectuées par les joueurs, tandis que les associations liées aux inscriptions et aux indices permettent de conserver les informations propres à chaque opération.

## 5. Normalisation

Le MCD a été conçu dans le but de respecter les règles de normalisation, notamment la troisième forme normale (3FN).

Les informations sont réparties entre les différentes entités afin d'éviter les répétitions inutiles et les incohérences dans la base de données.

Les identifiants permettent de distinguer chaque élément et les associations permettent de représenter les liens entre les différentes données.

## # MLD – Base de données CTF

## 1. Présentation

Ce document présente le Modèle Logique de Données (MLD) de notre plateforme **CTF (Capture The Flag)**.

Le MLD est obtenu à partir du Modèle Conceptuel de Données (MCD). Il permet de représenter les différentes tables de la base de données, leurs attributs ainsi que les relations entre elles.

## 2. Modèle Logique de Données

### PARTICIPANT
- **id_participant** (PK)
- p_pseudo
- p_email
- p_mot_de_passe_hash
- p_date_inscription

### ORGANISATEUR
- **id_participant** (PK, FK → PARTICIPANT.id_participant)

### EQUIPE
- **id_equipe** (PK)
- e_nomEquipe
- e_date_creation
- e_capitaine (FK → PARTICIPANT.id_participant)

### JOUEUR
- **id_participant** (PK, FK → PARTICIPANT.id_participant)
- id_equipe (FK → EQUIPE.id_equipe)

### DOMAINE
- **id_domaine** (PK)
- d_nom_domaine

### EVENEMENT
- **id_evenement** (PK)
- e_nom
- e_description
- e_date_debut
- e_date_fin
- e_heure_debut
- e_heure_fin
- id_organisateur (FK → ORGANISATEUR.id_participant)

### EPREUVE
- **id_epreuve** (PK)
- e_titre
- e_enonce
- e_difficulte
- e_nombrepoints
- e_flaghash
- id_evenement (FK → EVENEMENT.id_evenement)
- id_organisateur (FK → ORGANISATEUR.id_participant)
- id_domaine (FK → DOMAINE.id_domaine)

### INDICE
- **id_indice** (PK)
- i_texte
- i_coutpoints
- id_epreuve (FK → EPREUVE.id_epreuve)

### S_INSCRIT
- **id_equipe** (PK, FK → EQUIPE.id_equipe)
- **id_evenement** (PK, FK → EVENEMENT.id_evenement)
- date_inscription
- score_total
- date_score

### SOUMET
- **id_participant** (PK, FK → JOUEUR.id_participant)
- **id_epreuve** (PK, FK → EPREUVE.id_epreuve)
- **s_date** (PK)
- **s_heure** (PK)
- s_flag_propose
- s_resultat

### VALIDE
- **id_equipe** (PK, FK → EQUIPE.id_equipe)
- **id_epreuve** (PK, FK → EPREUVE.id_epreuve)
- date_validation

### DISQUALIFIE
- **id_disqualification** (PK)
- id_participant (FK → JOUEUR.id_participant)
- id_equipe (FK → EQUIPE.id_equipe)
- d_motif
- date_disqualification

### DEBLOQUE
- **id_equipe** (PK, FK → EQUIPE.id_equipe)
- **id_indice** (PK, FK → INDICE.id_indice)
- date_debloquage

## 3. Légende

- **PK (Primary Key)** : clé primaire permettant d'identifier chaque enregistrement de manière unique.
- **FK (Foreign Key)** : clé étrangère permettant d'établir une relation entre deux tables.
- **PK, FK** : attribut qui joue à la fois le rôle de clé primaire et de clé étrangère.

## 4. Description générale

La base de données est composée de 13 tables :

- **PARTICIPANT** centralise les informations des utilisateurs de la plateforme.
- **ORGANISATEUR** et **JOUEUR** représentent les différents rôles des participants.
- **EQUIPE** permet de regrouper les joueurs.
- **DOMAINE** classe les épreuves selon leur spécialité.
- **EVENEMENT** contient les informations relatives aux compétitions CTF.
- **EPREUVE** représente les défis proposés pendant les événements.
- **INDICE** contient les aides disponibles pour résoudre les épreuves.
- **S_INSCRIT** gère l'inscription des équipes aux événements.
- **SOUMET** conserve les tentatives de soumission des joueurs.
- **VALIDE** enregistre les épreuves réussies par les équipes.
- **DISQUALIFIE** conserve les informations relatives aux disqualifications.
- **DEBLOQUE** enregistre les indices débloqués par les équipes.

Ce MLD constitue la structure logique de notre base de données et sert de référence pour la création des tables dans MySQL.
