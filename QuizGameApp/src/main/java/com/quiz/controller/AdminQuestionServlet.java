package com.quiz.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.quiz.dao.QuestionDAO;
import com.quiz.model.Question;
import com.quiz.model.User;

@WebServlet("/adminQuestion")
public class AdminQuestionServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private QuestionDAO questionDAO = new QuestionDAO();

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        if (!isAdmin(request)) {
            response.sendRedirect("login.jsp");
            return;
        }

        int categoryId = Integer.parseInt(request.getParameter("categoryId"));
        String questionText = request.getParameter("questionText");
        String optionA = request.getParameter("optionA");
        String optionB = request.getParameter("optionB");
        String optionC = request.getParameter("optionC");
        String optionD = request.getParameter("optionD");
        String correctAnswer = request.getParameter("correctAnswer");
        String difficulty = request.getParameter("difficulty");

        Question q = new Question();
        q.setCategoryId(categoryId);
        q.setQuestionText(questionText);
        q.setOptionA(optionA);
        q.setOptionB(optionB);
        q.setOptionC(optionC);
        q.setOptionD(optionD);
        q.setCorrectAnswer(correctAnswer);
        q.setDifficulty(difficulty);

        boolean added = questionDAO.addQuestion(q);
        if (added) {
            response.sendRedirect("admin.jsp?catId=" + categoryId + "&msg=added");
        } else {
            response.sendRedirect("admin.jsp?catId=" + categoryId + "&error=failed");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        if (!isAdmin(request)) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        String catIdParam = request.getParameter("catId");
        int catId = (catIdParam != null && !catIdParam.isEmpty()) ? Integer.parseInt(catIdParam) : 1;

        if ("delete".equals(action)) {
            int questionId = Integer.parseInt(request.getParameter("id"));
            questionDAO.deleteQuestion(questionId);
            response.sendRedirect("admin.jsp?catId=" + catId + "&msg=deleted");
        }
    }

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return false;
        User user = (User) session.getAttribute("currentUser");
        return user != null && "ADMIN".equals(user.getRole());
    }
}