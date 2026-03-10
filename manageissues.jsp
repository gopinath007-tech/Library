<%@ include file="db/DBConnection.jsp" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (request.getParameter("return") != null) {
        int id = Integer.parseInt(request.getParameter("return"));
        PreparedStatement pst = con.prepareStatement("UPDATE issued_books SET return_date = NOW() WHERE id = ?");
        pst.setInt(1, id);
        pst.executeUpdate();
        response.sendRedirect("manageissues.jsp");
        return;
    }

    if (request.getParameter("delete") != null) {
        int id = Integer.parseInt(request.getParameter("delete"));
        PreparedStatement pst = con.prepareStatement("DELETE FROM issued_books WHERE id = ?");
        pst.setInt(1, id);
        pst.executeUpdate();
        response.sendRedirect("manageissues.jsp");
        return;
    }
    if ("true".equals(request.getParameter("clear"))) {
        Statement clearSt = con.createStatement();
        clearSt.executeUpdate("DELETE FROM issued_books WHERE return_date IS NOT NULL");
        response.sendRedirect("manageissues.jsp");
        return;
    }

    String rollParam = request.getParameter("search_roll");
    String query = "SELECT i.id, b.title, s.name, s.roll_no, i.issue_date, i.return_date " +
                   "FROM issued_books i " +
                   "JOIN books b ON i.book_id = b.id " +
                   "JOIN students s ON i.roll_no = s.roll_no";

    if (rollParam != null && !rollParam.trim().isEmpty()) {
        query += " WHERE s.roll_no = " + Integer.parseInt(rollParam);
    }

    query += " ORDER BY i.issue_date DESC";

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery(query);
%>

<html>
<head>
    <title>Manage Issued Books</title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        function confirmReturn(id) {
            if (confirm("Mark this book as returned?")) {
                window.location.href = "manageissues.jsp?return=" + id;
            }
        }

        function confirmDelete(id) {
            if (confirm("Delete this issued record permanently?")) {
                window.location.href = "manageissues.jsp?delete=" + id;
            }
        }

        function confirmClear() {
            if (confirm("This will delete ALL returned records. Continue?")) {
                window.location.href = "manageissues.jsp?clear=true";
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

<%
    if (request.getParameter("logout") != null) {
        session.invalidate();
        response.sendRedirect("login.jsp");
        return;
    }
%>

    <h2>Issued Books</h2>

<form method="get" style="margin-bottom: 16px; display: flex; gap: 10px; align-items: center; flex-wrap: wrap;">
    <input type="number" name="search_roll" placeholder="Search by Roll No" min="1" max="99"
           value="<%= rollParam != null ? rollParam : "" %>" style="padding: 6px; flex: 1; max-width: 200px;">
    <input type="submit" class="add-btn" value="Search">
    <a href="issuebook.jsp" class="add-btn">Issue New Book</a>
    <a href="javascript:void(0);" onclick="confirmClear()" class="delete-btn">Clear History</a>
</form>
    <table>
        <tr>
            <th>ID</th>
            <th>Book Title</th>
            <th>Student Name</th>
            <th>Roll No</th>
            <th>Issue Date</th>
            <th>Return Date</th>
            <th>Actions</th>
        </tr>

        <% while (rs.next()) { %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("name") %></td>
            <td><%= rs.getInt("roll_no") %></td>
            <td><%= rs.getDate("issue_date") %></td>
            <td><%= rs.getDate("return_date") != null ? rs.getDate("return_date") : "Not Returned" %></td>
            <td>
                <% if (rs.getDate("return_date") == null) { %>
                    <a href="javascript:void(0);" onclick="confirmReturn(<%= rs.getInt("id") %>)" class="edit-btn">Return</a>
                <% } %>
                <a href="javascript:void(0);" onclick="confirmDelete(<%= rs.getInt("id") %>)" class="delete-btn">Delete</a>
            </td>
        </tr>
        <% } %>
    </table>

</div>
</body>
</html>
