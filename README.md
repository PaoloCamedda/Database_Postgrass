# 🎮 Twitch Database Simulation

Benvenuto nel repository del progetto **Twitch Database Simulation**. Questo progetto si occupa della progettazione e dell'implementazione di un database relazionale che simula le funzionalità principali della piattaforma di streaming **Twitch** (gestione utenti, canali, dirette, abbonamenti, chat e donazioni).

---

## 🛠️ Tecnologie Utilizzate

Per lo sviluppo, la gestione e l'interrogazione del database sono stati utilizzati i seguenti strumenti:

[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![pgAdmin](https://img.shields.io/badge/pgAdmin-336791?style=for-the-badge&logo=pgadmin&logoColor=white)](https://www.pgadmin.org/)
[![SQL](https://img.shields.io/badge/SQL-CC2927?style=for-the-badge&logo=microsoft-sql-server&logoColor=white)](#)

---

## 📂 Struttura del Progetto

All'interno della cartella trovi tutti i file organizzati per le varie fasi di progettazione e popolamento:

*   **Documentazione e Schemi:**
    *   `Schema progettazione concettuale.pdf`: Il modello ER (Entità-Relazione) iniziale.
    *   `Schema progettazione logica.pdf`: La traduzione del modello in tabelle e vincoli.
    *   `DDL e DML.pdf`: Documentazione testuale delle scelte progettuali e delle query.
*   **Script SQL:**
    *   `camedda_tahiri_DDL.sql`: Script per la creazione del database, delle tabelle, delle chiavi (primarie/esterne) e dei vincoli.
    *   `camedda_tahitiPOP.sql`: Script per il popolamento iniziale del database con dati di test (Utenti, Streamer, Stream, Abbonati, ecc.).
    *   `camedda_tahiri_DMLUPD.sql`: Script contenente query di manipolazione dati, aggiornamenti (UPDATE) e operazioni di analisi.

---

## 🚀 Come Eseguire il Progetto

1.  **Apri pgAdmin** (o il tuo terminale PostgreSQL).
2.  Crea un nuovo database vuoto chiamato `twitch_simulation`.
3.  Esegui lo script DDL (`camedda_tahiri_DDL.sql`) per generare la struttura delle tabelle.
4.  Esegui lo script di popolamento (`camedda_tahitiPOP.sql`) per inserire i dati simulati.
5.  Utilizza il file `camedda_tahiri_DMLUPD.sql` per testare le query di aggiornamento e i casi d'uso.

---

## 👥 Autori
*   Paolo Camedda
*   Tahiri