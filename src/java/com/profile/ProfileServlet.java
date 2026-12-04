package com.profile;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    private static final String DB_URL =
            "jdbc:mysql://localhost:3306/StudentProfilesDB?useSSL=false&serverTimezone=UTC&characterEncoding=UTF-8";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "NewPass123!";

    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        ProfileBean profile = new ProfileBean();
        profile.setStudentID(request.getParameter("studentID").trim());
        profile.setName(request.getParameter("name").trim());
        profile.setProgramme(request.getParameter("programme").trim());
        profile.setEmail(request.getParameter("email").trim());
        profile.setHobbies(request.getParameter("hobbies").trim());
        profile.setIntroduction(request.getParameter("introduction").trim());

        String insertSql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) "
                + "VALUES (?, ?, ?, ?, ?, ?) "
                + "ON DUPLICATE KEY UPDATE name = VALUES(name), programme = VALUES(programme), "
                + "email = VALUES(email), hobbies = VALUES(hobbies), introduction = VALUES(introduction)";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(insertSql)) {

            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());
            ps.executeUpdate();

            request.setAttribute("profile", profile);
            RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
            dispatcher.forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            request.setAttribute("errorMessage", "Database error: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("viewProfiles.jsp");
            dispatcher.forward(request, response);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String deleteId = request.getParameter("deleteId");
        String searchQuery = request.getParameter("search");

        try (Connection conn = getConnection()) {
            if (deleteId != null && !deleteId.isBlank()) {
                String deleteSql = "DELETE FROM Profile WHERE studentID = ?";
                try (PreparedStatement delPs = conn.prepareStatement(deleteSql)) {
                    delPs.setString(1, deleteId.trim());
                    delPs.executeUpdate();
                }
                response.sendRedirect("ProfileServlet" + (searchQuery != null && !searchQuery.isBlank()
                        ? "?search=" + java.net.URLEncoder.encode(searchQuery.trim(), "UTF-8") : ""));
                return;
            }

            List<ProfileBean> profiles = new ArrayList<>();
            boolean hasSearch = searchQuery != null && !searchQuery.trim().isEmpty();

            String selectSql = hasSearch
                    ? "SELECT studentID, name, programme, email, hobbies, introduction FROM Profile "
                      + "WHERE studentID LIKE ? OR name LIKE ? ORDER BY name ASC"
                    : "SELECT studentID, name, programme, email, hobbies, introduction FROM Profile ORDER BY name ASC";

            try (PreparedStatement selPs = conn.prepareStatement(selectSql)) {
                if (hasSearch) {
                    String pattern = "%" + searchQuery.trim() + "%";
                    selPs.setString(1, pattern);
                    selPs.setString(2, pattern);
                }

                try (ResultSet rs = selPs.executeQuery()) {
                    while (rs.next()) {
                        ProfileBean p = new ProfileBean(
                                rs.getString("studentID"),
                                rs.getString("name"),
                                rs.getString("programme"),
                                rs.getString("email"),
                                rs.getString("hobbies"),
                                rs.getString("introduction")
                        );
                        profiles.add(p);
                    }
                }
            }

            request.setAttribute("profiles", profiles);
            request.setAttribute("searchQuery", hasSearch ? searchQuery.trim() : "");
            RequestDispatcher dispatcher = request.getRequestDispatcher("viewProfiles.jsp");
            dispatcher.forward(request, response);

        } catch (ClassNotFoundException | SQLException e) {
            request.setAttribute("errorMessage", "Database error: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("viewProfiles.jsp");
            dispatcher.forward(request, response);
        }
    }
}