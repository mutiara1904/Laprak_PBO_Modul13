package com.guestbook.model;

public class GuestMessage {
    private int id;
    private int userId;
    private String message;
    private java.sql.Timestamp createdAt;

    // joined fields dari tabel users
    private String username;
    private String fullName;

    public int getId()                              { return id; }
    public void setId(int id)                       { this.id = id; }

    public int getUserId()                          { return userId; }
    public void setUserId(int userId)               { this.userId = userId; }

    public String getMessage()                      { return message; }
    public void setMessage(String message)          { this.message = message; }

    public java.sql.Timestamp getCreatedAt()        { return createdAt; }
    public void setCreatedAt(java.sql.Timestamp t)  { this.createdAt = t; }

    public String getUsername()                     { return username; }
    public void setUsername(String username)        { this.username = username; }

    public String getFullName()                     { return fullName; }
    public void setFullName(String fullName)        { this.fullName = fullName; }
}
