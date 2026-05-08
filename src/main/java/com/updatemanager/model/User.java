package com.updatemanager.model;

/**
 * User.java - Model class representing a system user.
 * Maps to the 'users' table in the database.
 */
public class User {

    private int    id;
    private String fullname;
    private String email;
    private String username;
    private String password;
    private String role;
    private String createdAt;

    public User() {}

    public User(int id, String fullname, String email, String username, String password, String role) {
        this.id       = id;
        this.fullname = fullname;
        this.email    = email;
        this.username = username;
        this.password = password;
        this.role     = role;
    }

    public int    getId()                        { return id; }
    public void   setId(int id)                  { this.id = id; }

    public String getFullname()                  { return fullname; }
    public void   setFullname(String fullname)   { this.fullname = fullname; }

    public String getEmail()                     { return email; }
    public void   setEmail(String email)         { this.email = email; }

    public String getUsername()                  { return username; }
    public void   setUsername(String username)   { this.username = username; }

    public String getPassword()                  { return password; }
    public void   setPassword(String password)   { this.password = password; }

    public String getRole()                      { return role; }
    public void   setRole(String role)           { this.role = role; }

    public String getCreatedAt()                 { return createdAt; }
    public void   setCreatedAt(String createdAt) { this.createdAt = createdAt; }

    @Override
    public String toString() {
        return "User{id=" + id + ", username='" + username + "', role='" + role + "'}";
    }
}
