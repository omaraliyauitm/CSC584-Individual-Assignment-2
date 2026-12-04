CREATE DATABASE IF NOT EXISTS StudentProfilesDB
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE StudentProfilesDB;

CREATE TABLE IF NOT EXISTS Profile (
    studentID VARCHAR(20) PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    programme VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    hobbies VARCHAR(255) NOT NULL,
    introduction VARCHAR(500) NOT NULL
);
