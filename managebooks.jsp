<%@ include file="db/DBConnection.jsp" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String deleteId = request.getParameter("delete");
    if (deleteId != null) {
        PreparedStatement pst = con.prepareStatement("DELETE FROM books WHERE id = ?");
        pst.setInt(1, Integer.parseInt(deleteId));
        pst.executeUpdate();
        response.sendRedirect("managebooks.jsp");
        return;
    }

    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM books");
%>

<html>
<head>
    <title>Manage Books</title>
    <link rel="stylesheet" href="css/style.css">
    <script>
        function confirmDelete(bookId) {
            if (confirm("Are you sure you want to delete this book?")) {
                window.location.href = "managebooks.jsp?delete=" + bookId;
            }
        }
    </script>
</head>
<body>
<div class="container">

    <a href="dashboard.jsp" class="back-btn">Back to Dashboard</a>

    <h2>Manage Books</h2>

    <a href="addbook.jsp" class="add-btn">Add New Book</a>

    <table>
        <tr>
            <th>ID</th>
            <th>Title</th>
            <th>Author</th>
            <th>Category</th>
            <th>Quantity</th>
            <th>Actions</th>
        </tr>

        <% while(rs.next()) { %>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("author") %></td>
            <td><%= rs.getString("category") %></td>
            <td><%= rs.getInt("quantity") %></td>
            <td>
                <a href="editbook.jsp?id=<%= rs.getInt("id") %>" class="edit-btn">Edit</a>
                <a href="javascript:void(0);" onclick="confirmDelete(<%= rs.getInt("id") %>)" class="delete-btn">Delete</a>
            </td>
        </tr>
        <% } %>
    </table>

</div>
</body>
</html>
