package com.devstack.librarymanagementsystem.model;

public class RegularUser extends User{
    public RegularUser(String id, String username, String email, String password) {
        super(id, username, email, password, "Regular");
    }

    @Override
    public String getRole() {
        return "Regular User";
    }
}
