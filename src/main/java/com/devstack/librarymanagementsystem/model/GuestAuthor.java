package com.devstack.librarymanagementsystem.model;

public class GuestAuthor extends Author{
    private String invitedBy;    // Name of the librarian/admin who invited them
    private String contractEnd;  // Contract end date e.g. "2025-12-31"

    public GuestAuthor() {
        super();
        setType("guest");
    }

    public GuestAuthor(String authorId, String name, String bio, String email,
                       String booksWritten, String invitedBy, String contractEnd) {
        super(authorId, name, bio, email, booksWritten, "guest");
        this.invitedBy = invitedBy;
        this.contractEnd = contractEnd;
    }

    public String getInvitedBy() { return invitedBy; }
    public void setInvitedBy(String invitedBy) { this.invitedBy = invitedBy; }

    public String getContractEnd() { return contractEnd; }
    public void setContractEnd(String contractEnd) { this.contractEnd = contractEnd; }

    // Polymorphism
    @Override
    public String getDisplayInfo() {
        return "Guest Author: " + getName()
                + " | Contract ends: " + contractEnd
                + " | Invited by: " + invitedBy;
    }

    @Override
    public String getTypeLabel() {
        return "Guest Author";
    }

    @Override
    public String toFileString() {
        return super.toFileString() + "|" + invitedBy + "|" + contractEnd;
    }
}
