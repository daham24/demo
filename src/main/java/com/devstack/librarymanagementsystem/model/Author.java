package com.devstack.librarymanagementsystem.model;

public class Author {
    private String authorId;
    private String name;
    private String bio;
    private String email;
    private String booksWritten;
    private String type;

    public Author() {}

    public Author(String authorId, String name, String bio, String email,
                  String booksWritten, String type) {
        this.authorId = authorId;
        this.name = name;
        this.bio = bio;
        this.email = email;
        this.booksWritten = booksWritten;
        this.type = type;
    }

    public String getAuthorId() { return authorId; }
    public void setAuthorId(String authorId) { this.authorId = authorId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getBio() { return bio; }
    public void setBio(String bio) { this.bio = bio; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getBooksWritten() { return booksWritten; }
    public void setBooksWritten(String booksWritten) { this.booksWritten = booksWritten; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public String getDisplayInfo() {
        return "Author: " + name + " | Books: " + booksWritten;
    }

    public String getTypeLabel() {
        return "Author";
    }

    public String toFileString() {
        return authorId + "|" + name + "|" + bio + "|" + email
                + "|" + booksWritten + "|" + type;
    }

    // Factory method — returns correct subclass
    public static Author fromFileString(String line) {
        String[] p = line.split("\\|");

        if (p[5].equals("guest")) {
            GuestAuthor ga = new GuestAuthor();          // ← use default constructor
            ga.setAuthorId(p[0]);
            ga.setName(p[1]);
            ga.setBio(p[2]);
            ga.setEmail(p[3]);
            ga.setBooksWritten(p[4]);
            ga.setType(p[5]);
            ga.setInvitedBy(p.length > 6 ? p[6] : "");
            ga.setContractEnd(p.length > 7 ? p[7] : "");
            return ga;

        } else {
            PermanentAuthor pa = new PermanentAuthor(); // ← FIXED: use default constructor
            pa.setAuthorId(p[0]);                       // ← FIXED: use p[] not instance vars
            pa.setName(p[1]);
            pa.setBio(p[2]);
            pa.setEmail(p[3]);
            pa.setBooksWritten(p[4]);
            pa.setType(p[5]);
            pa.setDepartment(p.length > 6 ? p[6] : "");
            pa.setYearsActive(p.length > 7 ? Integer.parseInt(p[7]) : 0);
            return pa;
        }
    }

    @Override
    public String toString() {
        return "Author{id=" + authorId + ", name=" + name + ", type=" + type + "}";
    }
}