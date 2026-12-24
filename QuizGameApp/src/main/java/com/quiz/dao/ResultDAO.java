package com.quiz.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.quiz.model.QuizResult;
import com.quiz.util.DBConnection;

public class ResultDAO {

    public boolean saveResult(int userId, int categoryId, int score, int totalQuestions) {
        String sql = "INSERT INTO quiz_results (user_id, category_id, score, total_questions) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, userId);
            ps.setInt(2, categoryId);
            ps.setInt(3, score);
            ps.setInt(4, totalQuestions);
            
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<QuizResult> getTopLeaderboard(int limit) {
        List<QuizResult> list = new ArrayList<>();
        String sql = "SELECT r.result_id, u.username, c.category_name, r.score, r.total_questions, r.attempted_at "
                   + "FROM quiz_results r "
                   + "JOIN users u ON r.user_id = u.user_id "
                   + "JOIN categories c ON r.category_id = c.category_id "
                   + "ORDER BY (r.score / r.total_questions) DESC, r.score DESC, r.attempted_at ASC "
                   + "LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    QuizResult qr = new QuizResult();
                    qr.setResultId(rs.getInt("result_id"));
                    qr.setUsername(rs.getString("username"));
                    qr.setCategoryName(rs.getString("category_name"));
                    qr.setScore(rs.getInt("score"));
                    qr.setTotalQuestions(rs.getInt("total_questions"));
                    qr.setAttemptedAt(rs.getTimestamp("attempted_at"));
                    list.add(qr);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}