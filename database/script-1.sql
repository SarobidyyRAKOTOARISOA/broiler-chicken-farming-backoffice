

-- Exemple de script drop tables si elles existent
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS roles CASCADE;

-- Ici tu peux ajouter les CREATE TABLE ou les INSERT
-- CREATE TABLE users (id SERIAL PRIMARY KEY, name VARCHAR(255));
-- CREATE TABLE roles (id SERIAL PRIMARY KEY, role_name VARCHAR(255));


CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE
);