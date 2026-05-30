# GuestBook — Setup Guide

## Struktur Project
```
guestbook/
├── pom.xml
├── schema.sql
└── src/main/
    ├── java/com/guestbook/
    │   ├── dao/UserDAO.java
    │   ├── model/User.java
    │   ├── servlet/
    │   │   ├── LoginServlet.java
    │   │   └── LogoutServlet.java
    │   └── util/
    │       ├── DBUtil.java
    │       └── PasswordUtil.java
    └── webapp/
        ├── login.jsp
        └── WEB-INF/web.xml
```

## Cara Setup

### 1. Persiapkan Database
```bash
mysql -u root -p < schema.sql
```

### 2. Sesuaikan Konfigurasi DB
Buka `src/main/java/com/guestbook/util/DBUtil.java` dan ubah:
```java
private static final String DB_USER     = "root";          // ← username MySQL Anda
private static final String DB_PASSWORD = "your_password"; // ← password MySQL Anda
```

### 3. Build dengan Maven
```bash
cd guestbook
mvn clean package
```
File WAR akan dibuat di `target/guestbook.war`.

### 4. Deploy ke Tomcat 10+
Salin `guestbook.war` ke folder `webapps/` milik Tomcat, lalu start Tomcat:
```bash
cp target/guestbook.war $TOMCAT_HOME/webapps/
$TOMCAT_HOME/bin/startup.sh
```

### 5. Buka di Browser
```
http://localhost:8080/guestbook/login
```

## Kebutuhan Sistem
- Java 17+
- Maven 3.8+
- Tomcat 10+ (Jakarta EE)
- MySQL 8+

## Menambah User Baru
Untuk mendaftarkan user, buat `RegisterServlet.java` yang memanggil:
```java
String hash = PasswordUtil.hashPassword(plainPassword);
user.setPasswordHash(hash);
userDAO.save(user);
```
