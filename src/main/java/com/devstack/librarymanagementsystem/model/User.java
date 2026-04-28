package com.devstack.librarymanagementsystem.model;

public class User {
    private String id;
    private String username;
    private String email;
    private String password;
    private String membershipType;

    public User() {}

    public User(String id, String username, String email, String password, String membershipType) {
        this.id = id;
        this.username = username;
        this.email = email;
        this.password = password;
        this.membershipType = membershipType;
    }

    public String getId() { return id; }

    public void setId(String id) { this.id = id; }

    public String getUsername() { return username; }

    public void setUsername(String username) { this.username = username; }

    // getters and setters
    public String getEmail() { return email; }

    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }

    public void setPassword(String password) { this.password = password; }

    public String getMembershipType() { return membershipType; }

    public void setMembershipType(String membershipType) { this.membershipType = membershipType; }

    //Polymorphism
    public String getRole(){
        return "User";
    }

    public String toFileString(){
        return id + ", " + username + ", " +  password + ", " + membershipType;
    }
}
