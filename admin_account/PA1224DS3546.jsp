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
  <title>Change Password | Xtreme Fitness</title>
  <script src="js/prefixfree.min.js"></script>
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/welcome.css">
  <link rel="stylesheet" href="css/style.css">
  <link href="img/favicon.ico" rel="icon" type="image/x-icon">
  <style>
    body { padding-top: 50px; }
  </style>
</head>
<body data-spy="scroll" data-target="#my-navbar">
<%
  String new_user = (String) session.getAttribute("user_id");
  if (session.getAttribute("user_id") == null) {
    session.setAttribute("user_id", null);
%>
  <jsp:forward page="Invalid_Login.jsp"/>
<%
  }
  if (!"Admin".equals(new_user)) {
%>
  <jsp:forward page="Invalid_Login.jsp"/>
<%
  }
  String ids = request.getParameter("id");
  String username = "";
  Connection con = null;
  PreparedStatement pstmt = null;
  ResultSet rs = null;
  try {
    Class.forName(DRIVER);
    con = DriverManager.getConnection(CONNECTION_URL, SYSTEM, PASSWORD);
    pstmt = con.prepareStatement("select user_id from xtreme_userpwd where id=?");
    pstmt.setInt(1, Integer.parseInt(ids));
    con.setAutoCommit(false);
    rs = pstmt.executeQuery();
    con.commit();
    while (rs.next()) {
      username = rs.getString(1);
    }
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
        </ul>
        <ul class="nav navbar-nav navbar-right">
          <li><p>Welcome, <%= new_user%></p></li>
          <li><a href="logout.jsp"><span class="glyphicon glyphicon-log-out"></span> Log Out</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <div class="jumbotron">
    <div class="container text-center">
      <h1>Welcome to Xtreme Fitness Gym</h1>
      <p>LOSE WEIGHT AND GAIN HEALTH</p>
      <div class="btn-group">
        <a href="#registration" class="btn btn-success btn-lg">Change Password</a>
      </div>
    </div>
  </div>

  <div class="well">
    <div class="container">
      <div class="module form-module">
        <div class="toggle"><i class="fa fa-times fa-pencil"></i></div>
        <div class="form">
          <h2 id="registration">Change Password</h2>
          <form action="9ASS7445DAO.jsp" method="post">
            <input type="hidden" name="id" value="<%= ids%>">
            <input type="text" placeholder="Username" name="admin_user" value="<%= username%>" required/>
            <input id="text1" type="password" placeholder="New Password" name="password" required/>
            <input id="text2" type="password" placeholder="Re-Enter New Password" name="repassword" required/>
            <button onclick="return passcompr()">Change Password</button>
          </form>
        </div>
      </div>
    </div>
  </div>

  <%
    } catch (Exception e2) {
      con.rollback();
  %>
  <div class="module form-module">
    <div class="toggle"><i class="fa fa-times fa-pencil"></i></div>
    <div class="form">
      <h2><%= e2%></h2>
      <form action="CHP4$$09345.jsp" method="post">
        <button>OK</button>
      </form>
    </div>
  </div>
  <%
    } finally {
      try {
        if (con != null) { con.close(); con = null; }
      } catch (SQLException e) {
        out.println(e);
      }
    }
  %>

  <footer>
    <hr>
    <div class="copyright">
      <center>
        <p>Designed by: <a href="http://www.kdtechnology.in" target="_blank">K D Technology</a></p>
        <p>&copy; Copyright @ 2016</p>
      </center>
    </div>
  </footer>

  <script language="javascript">
    function passcompr() {
      var str1 = document.getElementById("text1").value;
      var str2 = document.getElementById("text2").value;
      if (str1 != str2) {
        alert("Re-Enter password is not matching");
        return false;
      }
    }
  </script>
  <script src="http://code.jquery.com/jquery-2.1.1.min.js"></script>
  <script src="js/bootstrap_3.3.5_js_bootstrap.min.js"></script>
</body>
</html>
