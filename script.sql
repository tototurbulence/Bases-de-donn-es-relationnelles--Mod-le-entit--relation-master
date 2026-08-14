-- ====== GYM ======
CREATE TABLE gym (
  gym_id        INT PRIMARY KEY,
  nom           VARCHAR(100) NOT NULL,
  adresse       VARCHAR(200) NOT NULL,
  telephone     VARCHAR(30)  NOT NULL
);

-- ====== MEMBRE ======
CREATE TABLE membre (
  membre_id      INT PRIMARY KEY,
  nom            VARCHAR(100) NOT NULL,
  prenom         VARCHAR(100) NOT NULL,
  adresse        VARCHAR(200) NOT NULL,
  date_naissance DATE NOT NULL,
  sexe           VARCHAR(10) NOT NULL,
  gym_id         INT NOT NULL,
  CONSTRAINT fk_membre_gym FOREIGN KEY (gym_id) REFERENCES gym(gym_id)
);

-- ====== SESSION ======
CREATE TABLE session (
  session_id    INT PRIMARY KEY,
  type_sport    VARCHAR(100) NOT NULL,
  horaire       TIMESTAMP NOT NULL,
  capacite_max  INT NOT NULL DEFAULT 20,
  gym_id        INT NOT NULL,
  CONSTRAINT fk_session_gym FOREIGN KEY (gym_id) REFERENCES gym(gym_id),
  CONSTRAINT chk_capacite CHECK (capacite_max = 20 OR capacite_max > 0)
);

-- ====== ENTRAINEUR ======
CREATE TABLE entraineur (
  coach_id   INT PRIMARY KEY,
  nom        VARCHAR(100) NOT NULL,
  prenom     VARCHAR(100) NOT NULL,
  age        INT NOT NULL,
  specialite VARCHAR(100) NOT NULL,
  CONSTRAINT chk_age CHECK (age > 0)
);

-- ====== INSCRIPTION_SESSION (MEMBRE <-> SESSION) ======
CREATE TABLE inscription_session (
  membre_id       INT NOT NULL,
  session_id      INT NOT NULL,
  date_inscription TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (membre_id, session_id),
  CONSTRAINT fk_insc_membre FOREIGN KEY (membre_id) REFERENCES membre(membre_id),
  CONSTRAINT fk_insc_session FOREIGN KEY (session_id) REFERENCES session(session_id)
);

-- ====== ENCADREMENT (ENTRAINEUR <-> SESSION) ======
CREATE TABLE encadrement (
  coach_id   INT NOT NULL,
  session_id INT NOT NULL,
  PRIMARY KEY (coach_id, session_id),
  CONSTRAINT fk_enc_coach FOREIGN KEY (coach_id) REFERENCES entraineur(coach_id),
  CONSTRAINT fk_enc_session FOREIGN KEY (session_id) REFERENCES session(session_id)
);
