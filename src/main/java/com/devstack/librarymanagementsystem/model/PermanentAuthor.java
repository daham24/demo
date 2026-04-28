package com.devstack.librarymanagementsystem.model;

public class PermanentAuthor extends Author{
    private String department;
    private int yearsActive;

    public PermanentAuthor() {
        super();
        setType("permanent");
    }

    public PermanentAuthor(String authorId, String name, String bio, String email, String booksWritten, String type, String department, int yearsActive) {
        super(authorId, name, bio, email, booksWritten, "permanent");
        this.department = department;
        this.yearsActive = yearsActive;
    }

    public String getDepartment() { return department; }

    public void setDepartment(String department) { this.department = department; }

    public int getYearsActive() { return yearsActive; }

    public void setYearsActive(int yearsActive) { this.yearsActive = yearsActive; }

    @Override
    public String getDisplayInfo() {
        return "Permanent Author: " + getName()
                + "| Department: " + department
                + "| Years Active: " + yearsActive;
    }

    @Override
    public String getTypeLabel() {
        return "Permanent Author (" + department + ")";
    }

    @Override
    public String toFileString() {
        return super.toFileString() + "|" + department + "|" + yearsActive;
    }
}
