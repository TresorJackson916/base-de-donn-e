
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

## 6. Conclusion

Ce MCD constitue la première étape de conception de la base de données de la plateforme CTF.

Il permet de représenter les principales fonctionnalités demandées dans le sujet et servira de base pour les prochaines étapes du projet, notamment la création du modèle logique et l'implémentation de la base de données en SQL.
