-- ─────────────────────────────────────────────────────────────
-- GuestBook Database Setup
-- Jalankan script ini sekali di MySQL Workbench atau terminal:
--   mysql -u root -p < schema.sql
-- ─────────────────────────────────────────────────────────────

CREATE DATABASE IF NOT EXISTS guestbook_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE guestbook_db;

-- ── Tabel Users ──────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
    id            INT          NOT NULL AUTO_INCREMENT,
    username      VARCHAR(50)  NOT NULL UNIQUE,
    email         VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(200) NOT NULL,
    full_name     VARCHAR(100),
    created_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ── Tabel Guest Messages ─────────────────────────────────────
CREATE TABLE IF NOT EXISTS guest_messages (
    id         INT          NOT NULL AUTO_INCREMENT,
    user_id    INT          NOT NULL,
    message    TEXT         NOT NULL,
    created_at TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ── Contoh data dummy (opsional, hapus di produksi) ───────────
-- Password untuk kedua user di bawah: "password123"
-- (hash dibuat dengan PasswordUtil.hashPassword("password123"))
-- Ganti hash ini setelah generate ulang dari aplikasi Anda!

INSERT IGNORE INTO users (username, email, password_hash, full_name) VALUES
('demo_user', 'demo@example.com',
 'PLACEHOLDER_HASH_GENERATE_VIA_APP',
 'Demo User');
