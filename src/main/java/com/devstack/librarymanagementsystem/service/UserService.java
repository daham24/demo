package com.devstack.librarymanagementsystem.service;

import com.devstack.librarymanagementsystem.model.User;
import com.devstack.librarymanagementsystem.model.RegularUser;
import com.devstack.librarymanagementsystem.model.AdminUser;
import java.io.*;
import java.util.*;

public class UserService {

    private static final String FILE_PATH = "data/users.txt";

    // READ — get all users
    public List<User> getAllUsers() throws IOException {
        List<User> users = new ArrayList<>();
        File file = new File(FILE_PATH);
        if (!file.exists()) return users;

        try (BufferedReader reader = new BufferedReader(new FileReader(file))) {
            String line;
            while ((line = reader.readLine()) != null) {
                String[] parts = line.split(",");
                if (parts.length == 5) {
                    User user = parts[4].equals("admin")
                            ? new AdminUser(parts[0], parts[1], parts[2], parts[3])
                            : new RegularUser(parts[0], parts[1], parts[2], parts[3]);
                    users.add(user);
                }
            }
        }
        return users;
    }

    // CREATE — add new user
    public void addUser(User user) throws IOException {
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, true))) {
            writer.write(user.toFileString());
            writer.newLine();
        }
    }

    // READ — find user by ID
    public User getUserById(String id) throws IOException {
        return getAllUsers().stream()
                .filter(u -> u.getId().equals(id))
                .findFirst().orElse(null);
    }

    // UPDATE — replace user line in file
    public void updateUser(User updatedUser) throws IOException {
        List<User> users = getAllUsers();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (User u : users) {
                if (u.getId().equals(updatedUser.getId())) {
                    writer.write(updatedUser.toFileString());
                } else {
                    writer.write(u.toFileString());
                }
                writer.newLine();
            }
        }
    }

    // DELETE — remove user from file
    public void deleteUser(String id) throws IOException {
        List<User> users = getAllUsers();
        try (BufferedWriter writer = new BufferedWriter(new FileWriter(FILE_PATH, false))) {
            for (User u : users) {
                if (!u.getId().equals(id)) {
                    writer.write(u.toFileString());
                    writer.newLine();
                }
            }
        }
    }

    // Helper: Generate unique ID
    public String generateId() {
        return "USR-" + System.currentTimeMillis();
    }
}
