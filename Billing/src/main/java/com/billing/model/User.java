package com.billing.model;

public class User {
    private String username;
    private String password; // In real apps, password should be hashed

    public User(String username, String password) {
        this.username = username;
        this.password = password;
    }

    public String getUsername() { return username; }
    public String getPassword() { return password; }
}
