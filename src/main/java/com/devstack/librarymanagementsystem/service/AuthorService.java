package com.devstack.librarymanagementsystem.service;

import com.devstack.librarymanagementsystem.model.*;
import java.io.*;
import java.util.*;

public class AuthorService {

    private static final String FILE_PATH = "data/authors.txt";

    public List<Author> getAllAuthors() throws IOException {
        List<Author> authors = new ArrayList<>();
        File file = new File(FILE_PATH);
        if (!file.exists()) return authors;

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().isEmpty()) {
                    authors.add(Author.fromFileString(line));
                }
            }
        }
        return authors;
    }

    public void addAuthor(Author author) throws IOException {
        File file = new File(FILE_PATH);
        file.getParentFile().mkdirs();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(file, true))) {
            writer.write(author.toFileString());
            writer.newLine();
        }
    }

    public Author getAuthorById(String authorId) throws IOException {
        return getAllAuthors().stream()
                .filter(a -> a.getAuthorId().equals(authorId))
                .findFirst().orElse(null);
    }

    public List<Author> searchAuthors(String keyword) throws IOException {
        String kw = keyword.toLowerCase();
        List<Author> result = new ArrayList<>();
        for (Author a : getAllAuthors()) {
            if (a.getName().toLowerCase().contains(kw)
                    || a.getBooksWritten().toLowerCase().contains(kw)
                    || a.getEmail().toLowerCase().contains(kw)) {
                result.add(a);
            }
        }
        return result;
    }

    public void updateAuthor(Author updated) throws IOException {
        List<Author> authors = getAllAuthors();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (Author a : authors) {
                if (a.getAuthorId().equals(updated.getAuthorId())) {
                    writer.write(updated.toFileString());
                } else {
                    writer.write(a.toFileString());
                }
                writer.newLine();
            }
        }
    }

    public void deleteAuthor(String authorId) throws IOException {
        List<Author> authors = getAllAuthors();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (Author a : authors) {
                if (!a.getAuthorId().equals(authorId)) {
                    writer.write(a.toFileString());
                    writer.newLine();
                }
            }
        }
    }

    public String generateId() {
        return "AU-" + System.currentTimeMillis();
    }
}
