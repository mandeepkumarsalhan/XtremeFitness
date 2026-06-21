<%@page contentType="text/html" import="java.util.*"%>
<%@page import="java.sql.*"%>
<%@ page import="java.util.Date,java.text.SimpleDateFormat,java.text.ParseException"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.io.*"%>
<%@page import="java.sql.Statement"%>
<%@ include file="ConnectionProvider.jsp"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Home | Xtreme Fitness</title>
  <script src="js/prefixfree.min.js"></script>
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/welcome.css">
  <link rel="stylesheet" href="css/home.css">
  <link href="img/favicon.ico" rel="icon" type="image/x-icon">
  <style>
    body { padding-top: 50px; }
  </style>
</head>
<body data-spy="scroll" data-target="#my-navbar">
<%
  String new_user = (String) session.getAttribute("user_id");
  if (!"Admin".equals(new_user)) {
%>
  <jsp:forward page="Invalid_Login.jsp"/>
<%
  }
  Connection con = null;
  PreparedStatement pstmt = null;
  ResultSet rs = null;
  SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
  try {
    Class.forName(DRIVER);
    con = DriverManager.getConnection(CONNECTION_URL, SYSTEM, PASSWORD);
    pstmt = con.prepareStatement("select count(*) from xtreme_registration where nxt_due = trunc(sysdate)");
    rs = pstmt.executeQuery();
    while (rs.next()) {
%>
  <nav class="navbar navbar-default navbar-fixed-top" id="my-navbar">
    <div class="container">
      <div class="navbar-header">
        <button type="button" class="navbar-toggle" data-toggle="collapse" data-target="#navbar-collapse">
          <span class="icon-bar"></span>
        </button>
        <a class="navbar-brand">Xtreme Fitness</a>
      </div>
      <div class="collapse navbar-collapse" id="navbar-collapse">
        <ul class="nav navbar-nav navbar-left">
          <li><a href="admin_home.jsp"><span class="glyphicon glyphicon-home"></span> Home</a></li>
          <li class="dropdown">
            <a class="dropdown-toggle" data-toggle="dropdown" href="#">
              <span class="glyphicon glyphicon-list-alt"></span> REGISTRATION <span class="caret"></span>
            </a>
            <ul class="dropdown-menu" style="background-color:#D8D8D8;">
              <li><a href="registration.jsp">New Registration Entry</a></li>
              <li class="divider"></li>
              <li><a href="view_regis.jsp">View Registration Entry</a></li>
            </ul>
          </li>
          <li class="dropdown">
            <a class="dropdown-toggle" data-toggle="dropdown" href="#">
              <span class="glyphicon glyphicon-user"></span> ADMIN RIGHT <span class="caret"></span>
            </a>
            <ul class="dropdown-menu" style="background-color:#D8D8D8;">
              <li><a href="nextdue.jsp">Next Due Alert</a></li>
              <li class="divider"></li>
              <li><a href="signup.jsp">New Sign Up</a></li>
              <li class="divider"></li>
              <li><a href="CHP4$$09345.jsp">Change Password</a></li>
            </ul>
          </li>
          <input type="hidden" name="alert" value="0">
          <li><a href="nextdue_dao.jsp"><span class="glyphicon glyphicon-eye-open"></span> No of Persons has to pay today: <%= rs.getString(1)%></a></li>
        </ul>
        <ul class="nav navbar-nav navbar-right">
          <li><p>Welcome, <%= new_user%></p></li>
          <li><a href="logout.jsp"><span class="glyphicon glyphicon-log-out"></span> Log Out</a></li>
        </ul>
      </div>
    </div>
  </nav>
  <div class="jumbotron">
    <div class="container text-center"></div>
  </div>
<%
    }
  } catch (Exception e2) {
    out.println(e2);
  } finally {
    try {
      if (con != null) { con.close(); con = null; }
    } catch (SQLException e) {
      out.println(e);
    }
  }
%>
  <script type="text/javascript">
    function preventBack() { window.history.forward(); }
    setTimeout("preventBack()", 10);
    window.onunload = function() { null };
  </script>
  <script src="js/code.jquery.com_jquery-2.1.1.js"></script>
  <script src="js/bootstrap_3.3.5_js_bootstrap.min.js"></script>
</body>
</html>
