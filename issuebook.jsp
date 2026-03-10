<%@ include file="db/DBConnection.jsp" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        int bookId = Integer.parseInt(request.getParameter("book_id"));
        int roll_no = Integer.parseInt(request.getParameter("roll_no"));

        PreparedStatement pst = con.prepareStatement(
            "INSERT INTO issued_books (book_id, roll_no, issue_date) VALUES (?, ?, NOW())"
        );
        pst.setInt(1, bookId);
        pst.setInt(2, roll_no);
        pst.executeUpdate();

        response.sendRedirect("manageissues.jsp");
        return;
    }
    Statement bookSt = con.createStatement();
    ResultSet bookRs = bookSt.executeQuery("SELECT id, title FROM books");

    Statement studentSt = con.createStatement();
    ResultSet studentRs = studentSt.executeQuery("SELECT roll_no, name FROM students ORDER BY roll_no");
%>

<html>
<head>
    <title>Issue Book</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <a href="manageissues.jsp" class="back-btn">Back to Manage Issues</a>
    <h2>Issue a Book</h2>

    <form method="post">
        <label>Select Book:</label>
        <select name="book_id" required>
            <option value="">-- Choose Book --</option>
            <% while (bookRs.next()) { %>
                <option value="<%= bookRs.getInt("id") %>"><%= bookRs.getString("title") %></option>
            <% } %>
        </select>

        <label>Select Student (Roll No):</label>
        <select name="roll_no" required>
            <option value="">-- Choose Student --</option>
            <% while (studentRs.next()) { %>
                <option value="<%= studentRs.getInt("roll_no") %>">
                    <%= studentRs.getInt("roll_no") %> - <%= studentRs.getString("name") %>
                </option>
            <% } %>
        </select>

        <input type="submit" class="add-btn" value="Issue Book">
    </form>
</div>
</body>
</html>
