<%@ include file="db/DBConnection.jsp" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if ("POST".equalsIgnoreCase(request.getMethod()) && request.getParameter("add_student") != null) {
        int roll_no = Integer.parseInt(request.getParameter("roll_no"));
        String name = request.getParameter("name");
        String department = request.getParameter("department");

        try {
            PreparedStatement pst = con.prepareStatement("INSERT INTO students (roll_no, name, department) VALUES (?, ?, ?)");
            pst.setInt(1, roll_no);
            pst.setString(2, name);
            pst.setString(3, department);
            pst.executeUpdate();
        } catch (Exception e) {
            out.println("<p style='color:red;'>Error: Roll Number already exists or invalid data.</p>");
        }
    }

    if (request.getParameter("delete") != null) {
        int roll_no = Integer.parseInt(request.getParameter("delete"));
        PreparedStatement pst = con.prepareStatement("DELETE FROM students WHERE roll_no = ?");
        pst.setInt(1, roll_no);
        pst.executeUpdate();
        response.sendRedirect("managestudents.jsp");
        return;
    }

    if (request.getParameter("logout") != null) {
        session.invalidate();
        response.sendRedirect("login.jsp");
        return;
    }

    String rollParam = request.getParameter("search_roll");
    String query = "SELECT * FROM students";
    if (rollParam != null && !rollParam.trim().isEmpty()) {
        query += " WHERE roll_no = " + Integer.parseInt(rollParam);
    }
    query += " ORDER BY roll_no ASC";
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery(query);
%>

<html>
<head>
    <title>Manage Students</title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        function confirmDelete(roll) {
            if (confirm("Delete student with roll number " + roll + "?")) {
                window.location.href = "managestudents.jsp?delete=" + roll;
            }
        }
    </script>
</head>
<body>
<div class="container">
    <a href="dashboard.jsp" class="back-btn">Back to Dashboard</a>
    <form method="post" style="text-align: right;">
        <input type="submit" name="logout" value="Logout" class="logout-btn">
    </form>

    <h2>Manage Students</h2>

    <form method="post">
        <input type="hidden" name="add_student" value="true">

        <label>Roll Number:</label>
        <input type="number" name="roll_no" min="1" max="99" required>

        <label>Name:</label>
        <input type="text" name="name" required>

        <label>Department:</label>
        <input type="text" name="department" required>

        <input type="submit" class="add-btn" value="Add Student">
    </form>

<form method="get" style="margin-top: 20px; display: flex; gap: 10px; align-items: center;">
    <input type="number" name="search_roll" placeholder="Enter Roll No" min="1" max="99"
           value="<%= rollParam != null ? rollParam : "" %>" style="flex: 1; padding: 6px;">
    <input type="submit" class="add-btn" value="Search">
</form>


    <h3>All Students</h3>
    <table>
        <tr>
            <th>Roll No</th>
            <th>Name</th>
            <th>Department</th>
            <th>Action</th>
        </tr>

        <% while (rs.next()) { %>
        <tr>
            <td><%= rs.getInt("roll_no") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getString("department") %></td>
            <td>
                <a href="javascript:void(0);" onclick="confirmDelete(<%= rs.getInt("roll_no") %>)" class="delete-btn">Delete</a>
            </td>
        </tr>
        <% } %>
    </table>

</div>
</body>
</html>
