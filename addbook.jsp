<%@ include file="db/DBConnection.jsp" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String category = request.getParameter("category");
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        PreparedStatement pst = con.prepareStatement("INSERT INTO books (title, author, category, quantity) VALUES (?, ?, ?, ?)");
        pst.setString(1, title);
        pst.setString(2, author);
        pst.setString(3, category);
        pst.setInt(4, quantity);
        pst.executeUpdate();

        response.sendRedirect("managebooks.jsp");
        return;
    }
%>
<html>
<head>
    <title>Add Book</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <a href="managebooks.jsp" class="back-btn">Back to Manage Books</a>
    <h2>Add New Book</h2>

    <form method="post">
        <input type="text" name="title" placeholder="Book Title" required>
        <input type="text" name="author" placeholder="Author Name" required>
        <input type="text" name="category" placeholder="Category" required>
        <input type="number" name="quantity" placeholder="Quantity" required>
        <input type="submit" value="Add Book">
    </form>
</div>
</body>
</html>
