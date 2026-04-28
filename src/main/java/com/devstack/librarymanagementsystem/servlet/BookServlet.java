package com.devstack.librarymanagementsystem.servlet;

import com.devstack.librarymanagementsystem.model.*;
import com.devstack.librarymanagementsystem.service.BookService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/books/*")
public class BookServlet extends HttpServlet {
    private final BookService bookService = new BookService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo();
        if (action == null) action = "/list";

        switch (action) {

            case "/list": {
                List<Book> books = bookService.getAllBooks();
                req.setAttribute("books", books);
                req.getRequestDispatcher("/views/book/list.jsp").forward(req, resp);
                break;
            }

            case "/add": {
                req.getRequestDispatcher("/views/book/add.jsp").forward(req, resp);
                break;
            }

            case "/search": {
                String keyword = req.getParameter("keyword");
                List<Book> results = (keyword != null && !keyword.isEmpty())
                        ? bookService.searchBooks(keyword)
                        : bookService.getAllBooks();
                req.setAttribute("books", results);
                req.setAttribute("keyword", keyword);
                req.getRequestDispatcher("/views/book/search.jsp").forward(req, resp);
                break;
            }

            case "/edit": {
                String id = req.getParameter("id");
                Book book = bookService.getBookById(id);
                req.setAttribute("book", book);
                req.getRequestDispatcher("/views/book/edit.jsp").forward(req, resp);
                break;
            }

            case "/delete": {
                String id = req.getParameter("id");
                bookService.deleteBook(id);
                resp.sendRedirect(req.getContextPath() + "/books/list");
                break;
            }

            default:
                resp.sendRedirect(req.getContextPath() + "/books/list");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo();
        if (action == null) action = "";

        switch (action) {

            case "/add": {
                String type    = req.getParameter("type");
                String bookId  = bookService.generateId();
                String title   = req.getParameter("title");
                String author  = req.getParameter("author");
                String genre   = req.getParameter("genre");
                String isbn    = req.getParameter("ISBN");
                int quantity   = Integer.parseInt(req.getParameter("quantity"));

                Book book;
                if (type.equals("ebook")) {
                    String fileFormat   = req.getParameter("fileFormat");
                    String downloadUrl  = req.getParameter("downloadUrl");
                    book = new EBook(bookId, title, author, genre,
                            isbn, quantity, fileFormat, downloadUrl);
                } else {
                    String shelfLocation = req.getParameter("shelfLocation");
                    int pageCount        = Integer.parseInt(req.getParameter("pageCount"));
                    book = new PrintedBook(bookId, title, author, genre,
                            isbn, quantity, shelfLocation, pageCount);
                }

                bookService.addBook(book);
                resp.sendRedirect(req.getContextPath() + "/books/list");
                break;
            }

            case "/edit": {
                String type    = req.getParameter("type");
                String bookId  = req.getParameter("bookId");
                String title   = req.getParameter("title");
                String author  = req.getParameter("author");
                String genre   = req.getParameter("genre");
                String isbn    = req.getParameter("ISBN");
                int quantity   = Integer.parseInt(req.getParameter("quantity"));

                Book book;
                if (type.equals("ebook")) {
                    String fileFormat  = req.getParameter("fileFormat");
                    String downloadUrl = req.getParameter("downloadUrl");
                    book = new EBook(bookId, title, author, genre,
                            isbn, quantity, fileFormat, downloadUrl);
                } else {
                    String shelfLocation = req.getParameter("shelfLocation");
                    int pageCount        = Integer.parseInt(req.getParameter("pageCount"));
                    book = new PrintedBook(bookId, title, author, genre,
                            isbn, quantity, shelfLocation, pageCount);
                }

                bookService.updateBook(book);
                resp.sendRedirect(req.getContextPath() + "/books/list");
                break;
            }

            default:
                resp.sendRedirect(req.getContextPath() + "/books/list");
        }
    }
}
