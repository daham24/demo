package com.devstack.librarymanagementsystem.model;

public class Review {
    private String reviewId;
    private String bookId;
    private String userId;
    private String username;
    private int rating;       // 1 to 5
    private String comment;
    private String date;
    private String type;      // "public" or "verified"
    private String status;

    public Review() {}

    public Review(String reviewId, String bookId, String userId, String username, int rating, String comment, String date, String type, String status) {
        this.reviewId = reviewId;
        this.bookId = bookId;
        this.userId = userId;
        this.username = username;
        this.rating = rating;
        this.comment = comment;
        this.date = date;
        this.type = type;
        this.status = status;
    }

    // Getters & Setters
    public String getReviewId() { return reviewId; }
    public void setReviewId(String reviewId) { this.reviewId = reviewId; }

    public String getBookId() { return bookId; }
    public void setBookId(String bookId) { this.bookId = bookId; }

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public int getRating() { return rating; }
    public void setRating(int rating) { this.rating = rating; }

    public String getComment() { return comment; }
    public void setComment(String comment) { this.comment = comment; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    // Polymorphism — overridden in subclasses
    public String getDisplayInfo() {
        return "Review by " + username + " | Rating: " + rating + "/5 | " + comment;
    }

    public String getTypeLabel() {
        return "Review";
    }

    // Star rating helper — e.g. rating 4 → "★★★★☆"
    public String getStarRating() {
        return "★".repeat(rating) + "☆".repeat(5 - rating);
    }

    // Save to file
    public String toFileString() {
        return reviewId + "|" + bookId + "|" + userId + "|" + username
                + "|" + rating + "|" + comment + "|" + date
                + "|" + type + "|" + status;
    }

    // Factory method — returns correct subclass
    public static Review fromFileString(String line) {
        String[] p = line.split("\\|");

        if (p[7].equals("public")) {
            // ...base fields...|type|status|isAnonymous
            PublicReview pr = new PublicReview();
            pr.setReviewId(p[0]);
            pr.setBookId(p[1]);
            pr.setUserId(p[2]);
            pr.setUsername(p[3]);
            pr.setRating(Integer.parseInt(p[4]));
            pr.setComment(p[5]);
            pr.setDate(p[6]);
            pr.setType(p[7]);
            pr.setStatus(p[8]);
            pr.setAnonymous(p.length > 9 && p[9].equals("true"));
            return pr;

        } else {
            // ...base fields...|type|status|verificationCode
            VerifiedReview vr = new VerifiedReview();
            vr.setReviewId(p[0]);
            vr.setBookId(p[1]);
            vr.setUserId(p[2]);
            vr.setUsername(p[3]);
            vr.setRating(Integer.parseInt(p[4]));
            vr.setComment(p[5]);
            vr.setDate(p[6]);
            vr.setType(p[7]);
            vr.setStatus(p[8]);
            vr.setVerificationCode(p.length > 9 ? p[9] : "");
            return vr;
        }
    }

    @Override
    public String toString() {
        return "Review{id=" + reviewId + ", bookId=" + bookId
                + ", rating=" + rating + ", type=" + type + "}";
    }
}
