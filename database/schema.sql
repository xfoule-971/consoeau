-- Création de la base de données
CREATE DATABASE IF NOT EXISTS consoeau_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;
USE consoeau_db;

-- Utilisateur
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(100),
    password VARCHAR(255),
    logement_type VARCHAR(50),
    nb_personnes INT,
    budget_mensuel DECIMAL(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Relevés compteur
CREATE TABLE readings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    index_value INT,
    date DATE,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Consommation calculée
CREATE TABLE consumptions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    value INT,
    start_date DATE,
    end_date DATE
);

-- Conseils
CREATE TABLE tips (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    description TEXT,
    saving_liters INT,
    saving_euros DECIMAL(10,2)
);

-- Professionnels
CREATE TABLE professionals (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    type VARCHAR(50),
    phone VARCHAR(20),
    rating FLOAT
);

