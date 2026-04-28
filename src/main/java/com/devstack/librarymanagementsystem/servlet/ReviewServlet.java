package com.devstack.librarymanagementsystem.servlet;

import com.devstack.librarymanagementsystem.model.*;
import com.devstack.librarymanagementsystem.service.ReviewService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/reviews/*")
public class ReviewServlet extends HttpServlet {
    private final ReviewService reviewService = new ReviewService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo();
        if (action == null) action = "/list";

        switch (action) {

            case "/list": {
                // All reviews — admin view
                List<Review> reviews = reviewService.getAllReviews();
                req.setAttribute("reviews", reviews);
                req.getRequestDispatcher("/views/review/list.jsp").forward(req, resp);
                break;
            }

            case "/view": {
                // Reviews for a specific book
                String bookId = req.getParameter("bookId");
                List<Review> reviews = reviewService.getReviewsByBookId(bookId);
                double avgRating = reviewService.getAverageRating(bookId);
                req.setAttribute("reviews", reviews);
                req.setAttribute("bookId", bookId);
                req.setAttribute("avgRating", avgRating);
                req.getRequestDispatcher("/views/review/view.jsp").forward(req, resp);
                break;
            }

            case "/submit": {
                // Show review submission form
                String bookId = req.getParameter("bookId");
                req.setAttribute("bookId", bookId);
                req.getRequestDispatcher("/views/review/submit.jsp").forward(req, resp);
                break;
            }

            case "/edit": {
                String id = req.getParameter("id");
                Review review = reviewService.getReviewById(id);
                req.setAttribute("review", review);
                req.getRequestDispatcher("/views/review/edit.jsp").forward(req, resp);
                break;
            }

            case "/delete": {
                String id = req.getParameter("id");
                reviewService.deleteReview(id);
                resp.sendRedirect(req.getContextPath() + "/reviews/list");
                break;
            }

            case "/remove": {
                // Admin soft-delete — sets status to "removed"
                String id = req.getParameter("id");
                reviewService.removeReview(id);
                resp.sendRedirect(req.getContextPath() + "/reviews/list");
                break;
            }

            default:
                resp.sendRedirect(req.getContextPath() + "/reviews/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo();
        if (action == null) action = "";

        switch (action) {

            case "/submit": {
                String type      = req.getParameter("type");
                String reviewId  = reviewService.generateId();
                String bookId    = req.getParameter("bookId");
                String userId    = req.getParameter("userId");
                String username  = req.getParameter("username");
                int rating       = Integer.parseInt(req.getParameter("rating"));
                String comment   = req.getParameter("comment");
                String date      = LocalDate.now().toString();

                Review review;
                if (type.equals("public")) {
                    boolean isAnonymous = req.getParameter("isAnonymous") != null;
                    review = new PublicReview(reviewId, bookId, userId, username,
                            rating, comment, date, "active", isAnonymous);
                } else {
                    String verificationCode = req.getParameter("verificationCode");
                    review = new VerifiedReview(reviewId, bookId, userId, username,
                            rating, comment, date, "active",
                            verificationCode);
                }

                reviewService.addReview(review);
                resp.sendRedirect(req.getContextPath() + "/reviews/view?bookId=" + bookId);
                break;
            }

            case "/edit": {
                String reviewId = req.getParameter("reviewId");
                Review existing = reviewService.getReviewById(reviewId);

                int rating     = Integer.parseInt(req.getParameter("rating"));
                String comment = req.getParameter("comment");

                existing.setRating(rating);
                existing.setComment(comment);

                reviewService.updateReview(existing);
                resp.sendRedirect(req.getContextPath()
                        + "/reviews/view?bookId=" + existing.getBookId());
                break;
            }

            default:
                resp.sendRedirect(req.getContextPath() + "/reviews/list");
        }
    }
}
