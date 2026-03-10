<%@ include file="db/DBConnection.jsp" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int bookId = Integer.parseInt(request.getParameter("id"));
    PreparedStatement pst = con.prepareStatement("SELECT * FROM books WHERE id = ?");
    pst.setInt(1, bookId);
    ResultSet rs = pst.executeQuery();

    if (!rs.next()) {
        response.sendRedirect("managebooks.jsp");
        return;
    }

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String category = request.getParameter("category");
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        PreparedStatement updatePst = con.prepareStatement("UPDATE books SET title=?, author=?, category=?, quantity=? WHERE id=?");
        updatePst.setString(1, title);
        updatePst.setString(2, author);
        updatePst.setString(3, category);
        updatePst.setInt(4, quantity);
        updatePst.setInt(5, bookId);
        updatePst.executeUpdate();

        response.sendRedirect("managebooks.jsp");
        return;
    }
%>
<html>
<head>
    <title>Edit Book</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <a href="managebooks.jsp" class="back-btn">Back to Manage Books</a>
    <h2>Edit Book</h2>

    <form method="post">
        <label for="title">Book Title:</label>
        <input type="text" id="title" name="title" value="<%= rs.getString("title") %>" required>

        <label for="author">Author:</label>
        <input type="text" id="author" name="author" value="<%= rs.getString("author") %>" required>

        <label for="category">Category:</label>
        <input type="text" id="category" name="category" value="<%= rs.getString("category") %>" required>

        <label for="quantity">Quantity:</label>
        <input type="number" id="quantity" name="quantity" value="<%= rs.getInt("quantity") %>" required>

        <input type="submit" value="Update Book">
    </form>
</div>
</body>
</html>
