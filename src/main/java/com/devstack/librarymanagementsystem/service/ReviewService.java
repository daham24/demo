package com.devstack.librarymanagementsystem.service;

import com.devstack.librarymanagementsystem.model.*;
import java.io.*;
import java.util.*;

public class ReviewService {

    private static final String FILE_PATH = "data/reviews.txt";

    public List<Review> getAllReviews() throws IOException {
        List<Review> reviews = new ArrayList<>();
        File file = new File(FILE_PATH);
        if (!file.exists()) return reviews;

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    reviews.add(Review.fromFileString(line));
                }
            }
        }
        return reviews;
    }

    public void addReview(Review review) throws IOException {
        File file = new File(FILE_PATH);
        file.getParentFile().mkdirs();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            writer.write(review.toFileString());
            writer.newLine();
        }
    }

    public Review getReviewById(String reviewId) throws IOException {
        return getAllReviews().stream()
                .filter(r -> r.getReviewId().equals(reviewId))
                .findFirst().orElse(null);
    }

    public List<Review> getReviewsByBookId(String bookId) throws IOException {
        List<Review> result = new ArrayList<>();
        for (Review r : getAllReviews()) {
            if (r.getBookId().equals(bookId) && r.getStatus().equals("active")) {
                result.add(r);
            }
        }
        return result;
    }

    public List<Review> getReviewsByUserId(String userId) throws IOException {
        List<Review> result = new ArrayList<>();
        for (Review r : getAllReviews()) {
            if (r.getUserId().equals(userId)) {
                result.add(r);
            }
        }
        return result;
    }

    public void updateReview(Review updated) throws IOException {
        List<Review> reviews = getAllReviews();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (Review r : reviews) {
                if (r.getReviewId().equals(updated.getReviewId())) {
                    writer.write(updated.toFileString());
                } else {
                    writer.write(r.toFileString());
                }
                writer.newLine();
            }
        }
    }

    public void deleteReview(String reviewId) throws IOException {
        List<Review> reviews = getAllReviews();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (Review r : reviews) {
                if (!r.getReviewId().equals(reviewId)) {
                    writer.write(r.toFileString());
                    writer.newLine();
                }
            }
        }
    }

    // Admin moderation — set status to "removed" instead of deleting
    public void removeReview(String reviewId) throws IOException {
        List<Review> reviews = getAllReviews();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (Review r : reviews) {
                if (r.getReviewId().equals(reviewId)) {
                    r.setStatus("removed");
                }
                writer.write(r.toFileString());
                writer.newLine();
            }
        }
    }

    public double getAverageRating(String bookId) throws IOException {
        List<Review> reviews = getReviewsByBookId(bookId);
        if (reviews.isEmpty()) return 0.0;
        return reviews.stream().mapToInt(Review::getRating).average().orElse(0.0);
    }

    public String generateId() {
        return "RV-" + System.currentTimeMillis();
    }

}
