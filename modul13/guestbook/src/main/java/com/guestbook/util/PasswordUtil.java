package com.guestbook.util;

import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.util.Base64;

/**
 * Utility untuk hashing password menggunakan SHA-256 + salt.
 * Untuk produksi, gunakan BCrypt (tambahkan bcrypt library ke pom.xml).
 */
public class PasswordUtil {

    /**
     * Hash password dengan salt acak.
     * Format hasil: base64(salt) + ":" + base64(hash)
     */
    public static String hashPassword(String plainPassword) {
        try {
            SecureRandom random = new SecureRandom();
            byte[] salt = new byte[16];
            random.nextBytes(salt);

            MessageDigest md = MessageDigest.getInstance("SHA-256");
            md.update(salt);
            byte[] hash = md.digest(plainPassword.getBytes());

            String saltB64 = Base64.getEncoder().encodeToString(salt);
            String hashB64 = Base64.getEncoder().encodeToString(hash);
            return saltB64 + ":" + hashB64;

        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException("SHA-256 tidak tersedia", e);
        }
    }

    /**
     * Verifikasi password terhadap hash yang tersimpan di database.
     */
    public static boolean verifyPassword(String plainPassword, String storedHash) {
        try {
            String[] parts = storedHash.split(":");
            if (parts.length != 2) return false;

            byte[] salt = Base64.getDecoder().decode(parts[0]);

            MessageDigest md = MessageDigest.getInstance("SHA-256");
            md.update(salt);
            byte[] hash = md.digest(plainPassword.getBytes());

            String computed = Base64.getEncoder().encodeToString(hash);
            return computed.equals(parts[1]);

        } catch (Exception e) {
            return false;
        }
    }
}
