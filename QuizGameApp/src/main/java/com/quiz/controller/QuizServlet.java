package com.quiz.controller;

import java.io.IOException;
import java.util.Collections;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.quiz.dao.QuestionDAO;
import com.quiz.model.Question;
import com.quiz.model.User;

@WebServlet("/startQuiz")
public class QuizServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private QuestionDAO questionDAO = new QuestionDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int categoryId = Integer.parseInt(request.getParameter("categoryId"));
        String categoryName = request.getParameter("categoryName");

        List<Question> questions = questionDAO.getQuestionsByCategory(categoryId);
        if (questions.isEmpty()) {
            response.sendRedirect("dashboard.jsp?error=noquestions");
            return;
        }

        Collections.shuffle(questions); // Randomize question order per attempt

        session.setAttribute("quizQuestions", questions);
        session.setAttribute("quizCategoryId", categoryId);
        session.setAttribute("quizCategoryName", categoryName);

        response.sendRedirect("quiz.jsp");
    }
}