package com.devstack.librarymanagementsystem.model;

public class PublicReview extends Review{
    private boolean isAnonymous;  // true = show "Anonymous" instead of username

    public PublicReview() {
        super();
        setType("public");
    }

    public PublicReview(String reviewId, String bookId, String userId, String username,
                        int rating, String comment, String date,
                        String status, boolean isAnonymous) {
        super(reviewId, bookId, userId, username, rating, comment, date, "public", status);
        this.isAnonymous = isAnonymous;
    }

    public boolean isAnonymous() { return isAnonymous; }
    public void setAnonymous(boolean anonymous) { isAnonymous = anonymous; }

    // Polymorphism — anonymous reviews hide the username
    @Override
    public String getDisplayInfo() {
        String displayName = isAnonymous ? "Anonymous" : getUsername();
        return "Public Review by " + displayName
                + " | Rating: " + getRating() + "/5 | " + getComment();
    }

    @Override
    public String getTypeLabel() {
        return isAnonymous ? "Anonymous Review" : "Public Review";
    }

    @Override
    public String toFileString() {
        return super.toFileString() + "|" + isAnonymous;
    }
}
