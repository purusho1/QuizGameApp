package com.quiz.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.quiz.dao.UserDAO;
import com.quiz.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDAO userDAO = new UserDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String loginType = request.getParameter("loginType"); // "PLAYER" or "ADMIN"

        User user = userDAO.loginUser(email, password);

        if (user == null) {
            response.sendRedirect("login.jsp?error=invalid");
            return;
        }

        // Enforce strict role separation between User Login and Admin Login
        if ("ADMIN".equals(loginType) && !"ADMIN".equals(user.getRole())) {
            response.sendRedirect("login.jsp?error=unauthorized_admin");
            return;
        }

        if ("PLAYER".equals(loginType) && "ADMIN".equals(user.getRole())) {
            response.sendRedirect("login.jsp?error=use_admin_login");
            return;
        }

        HttpSession session = request.getSession();
        session.setAttribute("currentUser", user);

        if ("ADMIN".equals(user.getRole())) {
            response.sendRedirect("admin.jsp");
        } else {
            response.sendRedirect("dashboard.jsp");
        }
    }
}