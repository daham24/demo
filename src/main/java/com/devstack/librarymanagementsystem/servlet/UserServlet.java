package com.devstack.librarymanagementsystem.servlet;

import com.devstack.librarymanagementsystem.model.*;
import com.devstack.librarymanagementsystem.service.UserService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/users/*")
public class UserServlet extends HttpServlet {
    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo(); // e.g. /list, /edit, /delete, /login, /search

        if (action == null || action.equals("/list")) {
            // READ: Show all users
            List<User> users = userService.getAllUsers();
            req.setAttribute("users", users);
            req.getRequestDispatcher("/views/user/list.jsp").forward(req, resp);

        } else if (action.equals("/register")) {
            // Show registration form
            req.getRequestDispatcher("/views/user/register.jsp").forward(req, resp);

        } else if (action.equals("/edit")) {
            // Show edit form for a user
            String id = req.getParameter("id");
            User user = userService.getUserById(id);
            req.setAttribute("user", user);
            req.getRequestDispatcher("/views/user/edit.jsp").forward(req, resp);

        } else if (action.equals("/delete")) {
            // DELETE: Remove user
            String id = req.getParameter("id");
            userService.deleteUser(id);
            resp.sendRedirect(req.getContextPath() + "/users/list");

        } else if (action.equals("/login")) {
            // doGet — show login page
            req.getRequestDispatcher("/views/user/login.jsp").forward(req, resp);

        } else if (action.equals("/search")) {
            // Search users
            String keyword = req.getParameter("keyword");
            List<User> results = userService.getAllUsers().stream()
                    .filter(u -> u.getUsername().toLowerCase().contains(keyword.toLowerCase())
                            || u.getEmail().toLowerCase().contains(keyword.toLowerCase()))
                    .collect(Collectors.toList());
            req.setAttribute("users", results);
            req.setAttribute("keyword", keyword);
            req.getRequestDispatcher("/views/user/list.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getPathInfo();

        if (action.equals("/register")) {
            // CREATE: Register new user
            String username = req.getParameter("username");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String type = req.getParameter("membershipType");

            String id = userService.generateId();
            User user = type.equals("admin")
                    ? new AdminUser(id, username, email, password)
                    : new RegularUser(id, username, email, password);

            userService.addUser(user);
            resp.sendRedirect(req.getContextPath() + "/users/list");

        } else if (action.equals("/edit")) {
            // UPDATE: Modify user
            String id = req.getParameter("id");
            String username = req.getParameter("username");
            String email = req.getParameter("email");
            String password = req.getParameter("password");
            String type = req.getParameter("membershipType");

            User user = type.equals("admin")
                    ? new AdminUser(id, username, email, password)
                    : new RegularUser(id, username, email, password);

            userService.updateUser(user);
            resp.sendRedirect(req.getContextPath() + "/users/list");

        } else if (action.equals("/login")) {
            // doPost — handle login
            String username = req.getParameter("username");
            String password = req.getParameter("password");

            User found = userService.getAllUsers().stream()
                    .filter(u -> u.getUsername().equals(username)
                            && u.getPassword().equals(password))
                    .findFirst().orElse(null);

            if (found != null) {
                req.getSession().setAttribute("loggedInUser", found);
                resp.sendRedirect(req.getContextPath() + "/");
            } else {
                req.setAttribute("error", "Invalid username or password.");
                req.getRequestDispatcher("/views/user/login.jsp").forward(req, resp);
            }
        }
    }
}