package com.devstack.librarymanagementsystem.service;

import com.devstack.librarymanagementsystem.model.*;
import java.io.*;
import java.util.*;

public class BookService {
    private static final String FILE_PATH = "data/books.txt";

    public List<Book> getAllBooks() throws IOException {
        List<Book> books = new ArrayList<>();
        File file = new File(FILE_PATH);
        if (!file.exists()) return books;

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    books.add(Book.fromFileString(line));
                }
            }
        }
        return books;
    }

    public void addBook(Book book) throws IOException {
        File file = new File(FILE_PATH);
        file.getParentFile().mkdirs();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            writer.write(book.toFileString());
            writer.newLine();
        }
    }

    public Book getBookById(String bookId) throws IOException {
        return getAllBooks().stream()
                .filter(b -> b.getBookID().equals(bookId))
                .findFirst().orElse(null);
    }

    public List<Book> searchBooks(String keyword) throws IOException {
        String kw = keyword.toLowerCase();
        List<Book> result = new ArrayList<>();
        for (Book b : getAllBooks()) {
            if (b.getTitle().toLowerCase().contains(kw)
                    || b.getAuthor().toLowerCase().contains(kw)
                    || b.getGenre().toLowerCase().contains(kw)
                    || b.getISBN().contains(kw)) {
                result.add(b);
            }
        }
        return result;
    }

    public void updateBook(Book updated) throws IOException {
        List<Book> books = getAllBooks();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (Book b : books) {
                if (b.getBookID().equals(updated.getBookID())) {
                    writer.write(updated.toFileString());
                } else {
                    writer.write(b.toFileString());
                }
                writer.newLine();
            }
        }
    }

    public void deleteBook(String bookId) throws IOException {
        List<Book> books = getAllBooks();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (Book b : books) {
                if (!b.getBookID().equals(bookId)) {
                    writer.write(b.toFileString());
                    writer.newLine();
                }
            }
        }
    }

    public String generateId() {
        return "BK-" + System.currentTimeMillis();
    }

}
