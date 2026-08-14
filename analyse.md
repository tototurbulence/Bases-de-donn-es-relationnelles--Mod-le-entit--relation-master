1) Entités et attributs
    GYM
        gym_id (PK)
        nom
        adresse
        téléphone
        
    MEMBRE
        membre_id (PK) (identifiant unique)
        nom
        prénom
        adresse
        date_naissance
        sexe
        gym_id (FK) (le gym où il est inscrit)

    SESSION
        session_id (PK)
        type_sport
        horaire (date/heure)
        capacité_max = 20
        gym_id (FK) (la session appartient à un gym)

ENTRAINEUR
        coach_id (PK)
        nom
        prénom
        âge
        spécialité
=========================================================================================================================================
2) Relations + cardinalités
    A) GYM — MEMBRE (Inscription)
        Un gym a 0..N membres
        Un membre est inscrit dans 1..1 gym
➡️ 1 (GYM) —— (0..N) MEMBRE


    B) GYM — SESSION (Organisation)
        Un gym organise 0..N sessions
        Une session se déroule dans 1..1 gym
➡️ 1 (GYM) —— (0..N) SESSION


    C) MEMBRE — SESSION (Participation / Réservation)
        Un membre peut participer à 0..N sessions
        Une session peut accueillir 0..20 membres
➡️ MEMBRE (0..N) —— (0..20) SESSION


# Relation M:N → table associative INSCRIPTION_SESSION

    INSCRIPTION_SESSION

        membre_id (FK)
        session_id (FK)
        date_inscription (optionnel)
        statut (optionnel : inscrit/annulé)
        PK possible : (membre_id, session_id)

D) ENTRAINEUR — SESSION (Encadrement)

        Un entraîneur peut encadrer 0..N sessions
        Une session est encadrée par 0..2 entraîneurs
➡️ ENTRAINEUR (0..N) —— (0..2) SESSION

📌 Relation M:N → table associative ENCADREMENT

    ENCADREMENT

        coach_id (FK)
        session_id (FK)
        PK : (coach_id, session_id)

3) Schéma ER en texte (lisible)

    GYM 1 —— N MEMBRE
    GYM 1 —— N SESSION

MEMBRE N —— N SESSION (max 20 côté SESSION) via INSCRIPTION_SESSION
ENTRAINEUR N —— N SESSION (max 2 côté SESSION) via ENCADREMENT