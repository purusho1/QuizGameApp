package com.quiz.controller;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.quiz.dao.ResultDAO;
import com.quiz.model.Question;
import com.quiz.model.User;

@WebServlet("/submitQuiz")
public class SubmitQuizServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ResultDAO resultDAO = new ResultDAO();

    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("currentUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("currentUser");
        List<Question> questions = (List<Question>) session.getAttribute("quizQuestions");
        Integer categoryId = (Integer) session.getAttribute("quizCategoryId");
        String categoryName = (String) session.getAttribute("quizCategoryName");

        if (questions == null || categoryId == null) {
            response.sendRedirect("dashboard.jsp");
            return;
        }

        int score = 0;
        for (Question q : questions) {
            String selectedOption = request.getParameter("q_" + q.getQuestionId());
            if (selectedOption != null && selectedOption.equalsIgnoreCase(q.getCorrectAnswer())) {
                score++;
            }
        }

        int totalQuestions = questions.size();
        resultDAO.saveResult(user.getUserId(), categoryId, score, totalQuestions);

        // Clean up active quiz session attributes
        session.removeAttribute("quizQuestions");
        session.removeAttribute("quizCategoryId");
        session.removeAttribute("quizCategoryName");

        request.setAttribute("score", score);
        request.setAttribute("totalQuestions", totalQuestions);
        request.setAttribute("categoryName", categoryName);
        request.getRequestDispatcher("result.jsp").forward(request, response);
    }
}