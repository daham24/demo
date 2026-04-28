package com.devstack.librarymanagementsystem.servlet;

import com.devstack.librarymanagementsystem.model.*;
import com.devstack.librarymanagementsystem.service.AuthorService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/authors/*")
public class AuthorServlet extends HttpServlet{
    private final AuthorService authorService = new AuthorService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo();
        if (action == null) action = "/list";

        switch (action) {

            case "/list": {
                List<Author> authors = authorService.getAllAuthors();
                req.setAttribute("authors", authors);
                req.getRequestDispatcher("/views/author/list.jsp").forward(req, resp);
                break;
            }

            case "/register": {
                req.getRequestDispatcher("/views/author/register.jsp").forward(req, resp);
                break;
            }

            case "/search": {
                String keyword = req.getParameter("keyword");
                List<Author> results = (keyword != null && !keyword.isEmpty())
                        ? authorService.searchAuthors(keyword)
                        : authorService.getAllAuthors();
                req.setAttribute("authors", results);
                req.setAttribute("keyword", keyword);
                req.getRequestDispatcher("/views/author/list.jsp").forward(req, resp);
                break;
            }

            case "/edit": {
                String id = req.getParameter("id");
                Author author = authorService.getAuthorById(id);
                req.setAttribute("author", author);
                req.getRequestDispatcher("/views/author/edit.jsp").forward(req, resp);
                break;
            }

            case "/delete": {
                String id = req.getParameter("id");
                authorService.deleteAuthor(id);
                resp.sendRedirect(req.getContextPath() + "/authors/list");
                break;
            }

            default:
                resp.sendRedirect(req.getContextPath() + "/authors/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo();
        if (action == null) action = "";

        switch (action) {

            case "/register": {
                String type         = req.getParameter("type");
                String authorId     = authorService.generateId();
                String name         = req.getParameter("name");
                String bio          = req.getParameter("bio");
                String email        = req.getParameter("email");
                String booksWritten = req.getParameter("booksWritten");

                Author author;
                if (type.equals("guest")) {
                    String invitedBy   = req.getParameter("invitedBy");
                    String contractEnd = req.getParameter("contractEnd");
                    author = new GuestAuthor(authorId, name, bio, email,
                            booksWritten, invitedBy, contractEnd);
                } else {
                    String department = req.getParameter("department");
                    int yearsActive   = Integer.parseInt(req.getParameter("yearsActive"));
                    author = new PermanentAuthor(
                    );
                }

                authorService.addAuthor(author);
                resp.sendRedirect(req.getContextPath() + "/authors/list");
                break;
            }

            case "/edit": {
                String type         = req.getParameter("type");
                String authorId     = req.getParameter("authorId");
                String name         = req.getParameter("name");
                String bio          = req.getParameter("bio");
                String email        = req.getParameter("email");
                String booksWritten = req.getParameter("booksWritten");

                Author author;
                if (type.equals("guest")) {
                    String invitedBy   = req.getParameter("invitedBy");
                    String contractEnd = req.getParameter("contractEnd");
                    author = new GuestAuthor(authorId, name, bio, email,
                            booksWritten, invitedBy, contractEnd);
                } else {
                    String department = req.getParameter("department");
                    int yearsActive   = Integer.parseInt(req.getParameter("yearsActive"));
                    author = new PermanentAuthor(
                    );
                }

                authorService.updateAuthor(author);
                resp.sendRedirect(req.getContextPath() + "/authors/list");
                break;
            }

            default:
                resp.sendRedirect(req.getContextPath() + "/authors/list");
        }
    }
}
