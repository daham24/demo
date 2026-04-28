package com.devstack.librarymanagementsystem.model;

public class VerifiedReview extends Review{
    // Code generated when user borrowed the book — proves they actually read it
    private String verificationCode;

    public VerifiedReview() {
        super();
        setType("verified");
    }

    public VerifiedReview(String reviewId, String bookId, String userId, String username,
                          int rating, String comment, String date,
                          String status, String verificationCode) {
        super(reviewId, bookId, userId, username, rating, comment, date, "verified", status);
        this.verificationCode = verificationCode;
    }

    public String getVerificationCode() { return verificationCode; }
    public void setVerificationCode(String verificationCode) {
        this.verificationCode = verificationCode;
    }

    // Polymorphism — verified reviews show a trust badge
    @Override
    public String getDisplayInfo() {
        return "✔ Verified Review by " + getUsername()
                + " | Rating: " + getRating() + "/5 | " + getComment()
                + " [Code: " + verificationCode + "]";
    }

    @Override
    public String getTypeLabel() {
        return "Verified Purchase Review";
    }

    @Override
    public String toFileString() {
        return super.toFileString() + "|" + verificationCode;
    }
}
