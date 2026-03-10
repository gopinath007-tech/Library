<%@ page import="java.sql.*" %>
<%
    Connection con = null;
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/library_db", "root", "kinggopi007");
        application.setAttribute("con", con);
    } catch (Exception e) {
        out.println("Database Connection Error: " + e.getMessage());
    }
%>
