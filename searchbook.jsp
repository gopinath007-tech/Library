<%@ include file="db/DBConnection.jsp" %>
<html>
<head>
    <title>Search Books</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <h2>Search Books</h2>
    <form method="get">
        Enter Keyword: <input type="text" name="key" required>
        <input type="submit" value="Search">
    </form>
<%
    String key = request.getParameter("key");
    if (key != null && !key.trim().equals("")) {
        PreparedStatement pst = con.prepareStatement(
            "SELECT * FROM books WHERE title LIKE ? OR author LIKE ? OR category LIKE ?");
        String likeKey = "%" + key + "%";
        pst.setString(1, likeKey);
        pst.setString(2, likeKey);
        pst.setString(3, likeKey);
        ResultSet rs = pst.executeQuery();
%>
    <table border="1">
        <tr><th>ID</th><th>Title</th><th>Author</th><th>Category</th><th>Quantity</th></tr>
<%
        while (rs.next()) {
%>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("title") %></td>
            <td><%= rs.getString("author") %></td>
            <td><%= rs.getString("category") %></td>
            <td><%= rs.getInt("quantity") %></td>
        </tr>
<%
        }
    }
%>
    </table>
</div>
</body>
</html>
