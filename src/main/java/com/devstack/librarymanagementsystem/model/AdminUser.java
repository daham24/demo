package com.devstack.librarymanagementsystem.model;

public class AdminUser extends User{
    public AdminUser(String id, String username, String email, String password) {
        super(id, username, email, password, "admin");
    }

    @Override
    public String getRole() {
        return "Administrator";
    }
}
