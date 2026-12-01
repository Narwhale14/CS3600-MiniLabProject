CREATE DATABASE IF NOT EXISTS shortlink;
USE shortlink;

CREATE USER IF NOT EXISTS 'shortlink'@'localhost' IDENTIFIED BY 'shortlink';
GRANT ALL ON shortlink.* TO 'shortlink'@'localhost';

CREATE TABLE users (
    user_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NULL
);

CREATE TABLE links (
    link_id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT UNSIGNED NULL,
    link TEXT NOT NULL,
    code VARCHAR(24) NOT NULL UNIQUE,
    private BOOL NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);
