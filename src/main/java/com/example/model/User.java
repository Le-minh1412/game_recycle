package com.example.model;

public class User {
    private int accountId;
    private String username;
    private String password;
    private String phone;
    private String fullName;

    public User() {}

    public User(int accountId, String username, String password, String phone,String fullName) {
        this.accountId = accountId;
        this.username = username;
        this.password = password;
        this.phone = phone;
        this.fullName = fullName;
    }

    public int getAccountId() {
        return accountId;
    }

    public void setAccountId(int accountId) {
        this.accountId = accountId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }
    public String getFullName() {
        return fullName;
    }   
    public void setFullName(String fullName) {
        this.fullName = fullName;
    }
}

