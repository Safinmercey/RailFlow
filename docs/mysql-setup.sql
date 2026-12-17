-- RailFlow MySQL 8.0 Setup Script (Non-destructive)
-- Run this using MySQL 8.0 CLI or MySQL Workbench as a privileged user (e.g., root).
-- Replace <CHOOSE_A_STRONG_PASSWORD> before running. Never commit real passwords!

CREATE DATABASE IF NOT EXISTS railflow_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

CREATE USER IF NOT EXISTS 'railflow_app'@'localhost'
  IDENTIFIED BY '<CHOOSE_A_STRONG_PASSWORD>';

GRANT ALL PRIVILEGES ON railflow_db.* TO 'railflow_app'@'localhost';

FLUSH PRIVILEGES;
