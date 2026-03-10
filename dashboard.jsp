<%@ include file="db/DBConnection.jsp" %>
<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Statement st = con.createStatement();
    ResultSet bookRs = st.executeQuery("SELECT COUNT(*) FROM books");
    bookRs.next();
    int bookCount = bookRs.getInt(1);

    ResultSet studentRs = st.executeQuery("SELECT COUNT(*) FROM students");
    studentRs.next();
    int studentCount = studentRs.getInt(1);

    ResultSet issueRs = st.executeQuery("SELECT COUNT(*) FROM issued_books WHERE return_date IS NULL");
    issueRs.next();
    int issueCount = issueRs.getInt(1);
%>

<html>
<head>
    <title>Library Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">

    <form method="post" style="text-align: right;">
        <input type="submit" class="logout-btn" name="logout" value="Logout">
    </form>

<%
    if (request.getParameter("logout") != null) {
        session.invalidate();
        response.sendRedirect("login.jsp");
        return;
    }
%>

    <h1>Welcome to Library Dashboard</h1>

    <div class="dashboard-cards">
        <div class="card">
            <h2><%= bookCount %></h2>
            <p>Total Books</p>
        </div>
        <div class="card">
            <h2><%= studentCount %></h2>
            <p>Total Students</p>
        </div>
        <div class="card">
            <h2><%= issueCount %></h2>
            <p>Books Issued</p>
        </div>
    </div>

    <div class="nav-links">
        <a href="managebooks.jsp">Manage Books</a>
        <a href="managestudents.jsp">Manage Students</a>
        <a href="manageissues.jsp">Issue / Return Books</a>
    </div>

</div>
</body>
</html>
