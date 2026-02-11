-- Create Database
CREATE DATABASE UserManagementDB;
GO

-- Use Database
USE UserManagementDB;
GO

-- ROLE TABLE
CREATE TABLE role (
    id INT PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL
);

-- USER ACCOUNT TABLE
CREATE TABLE user_account (
    id INT PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    email VARCHAR(254) NOT NULL,
    password VARCHAR(200) NOT NULL,
    password_salt VARCHAR(50),
    password_hash_algorithm VARCHAR(50)
);

-- STATUS TABLE
CREATE TABLE status (
    id INT PRIMARY KEY,
    status_name VARCHAR(100) NOT NULL,
    is_user_working BIT
);

-- USER HAS ROLE TABLE
CREATE TABLE user_has_role (
    id INT PRIMARY KEY,
    role_start_time DATETIME,
    role_end_time DATETIME,
    user_account_id INT,
    role_id INT,
    FOREIGN KEY (user_account_id) REFERENCES user_account(id),
    FOREIGN KEY (role_id) REFERENCES role(id)
);

-- USER HAS STATUS TABLE
CREATE TABLE user_has_status (
    id INT PRIMARY KEY,
    status_start_time DATETIME,
    status_end_time DATETIME,
    user_account_id INT,
    status_id INT,
    FOREIGN KEY (user_account_id) REFERENCES user_account(id),
    FOREIGN KEY (status_id) REFERENCES status(id)
);

-- INSERT DATA
INSERT INTO role VALUES
(1, 'Admin'),
(2, 'Employee');

INSERT INTO user_account VALUES
(1, 'Suhani', 'suhani@gmail.com', 'pass123', 'salt1', 'SHA256'),
(2, 'Rahul', 'rahul@gmail.com', 'pass456', 'salt2', 'SHA256');

INSERT INTO status VALUES
(1, 'Active', 1),
(2, 'Inactive', 0);

INSERT INTO user_has_role VALUES
(1, GETDATE(), NULL, 1, 1),
(2, GETDATE(), NULL, 2, 2);

INSERT INTO user_has_status VALUES
(1, GETDATE(), NULL, 1, 1),
(2, GETDATE(), NULL, 2, 2);

-- DELETE DATA
DELETE FROM user_has_status;
DELETE FROM user_has_role;
DELETE FROM user_account;
DELETE FROM status;
DELETE FROM role;
