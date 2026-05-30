package com.guestbook.model;

public class User {
    private int id;
    private String username;
    private String email;
    private String passwordHash;
    private String fullName;
    private java.sql.Timestamp createdAt;

    public User() {}

    public User(String username, String email, String passwordHash, String fullName) {
        this.username     = username;
        this.email        = email;
        this.passwordHash = passwordHash;
        this.fullName     = fullName;
    }

    public int getId()                         { return id; }
    public void setId(int id)                  { this.id = id; }

    public String getUsername()                { return username; }
    public void setUsername(String username)   { this.username = username; }

    public String getEmail()                   { return email; }
    public void setEmail(String email)         { this.email = email; }

    public String getPasswordHash()            { return passwordHash; }
    public void setPasswordHash(String h)      { this.passwordHash = h; }

    public String getFullName()                { return fullName; }
    public void setFullName(String fullName)   { this.fullName = fullName; }

    public java.sql.Timestamp getCreatedAt()          { return createdAt; }
    public void setCreatedAt(java.sql.Timestamp t)    { this.createdAt = t; }
}
