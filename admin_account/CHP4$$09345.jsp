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
      <div class="row">
        <div class="col-lg-2"></div>
        <div class="col-lg-8">
          <div class="panel panel-warning">
            <div class="panel-heading">
              <h3 id="registration"><span class="glyphicon glyphicon-lock"></span> Admin Right <small style="color:white">Password Change</small></h3>
            </div>
            <div class="panel-body">
              <%
                String name = null;
                String address = null;
                String serial_id = null;
                Connection con = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                try {
                  Class.forName(DRIVER);
                  con = DriverManager.getConnection(CONNECTION_URL, SYSTEM, PASSWORD);
                  pstmt = con.prepareStatement("select * from xtreme_userpwd");
                  rs = pstmt.executeQuery();
              %>
              <div class="well">
                <div class="container">
                  <div class="col-md-8">
                    <table id="mytable" class="table table-hover">
                      <thead>
                        <tr>
                          <th>Name</th>
                          <th>Mob No</th>
                          <th>User ID</th>
                        </tr>
                      </thead>
                      <tbody>
                        <% while (rs.next()) { %>
                        <tr>
                          <td style="display:none"><%= rs.getString(1)%></td>
                          <td style="width:25%"><%= name = rs.getString(2)%></td>
                          <td style="width:40%"><%= rs.getString(3)%></td>
                          <td><%= address = rs.getString(4)%></td>
                          <td style="width:40%">
                            <a href="<%= "PA1224DS3546.jsp?id=" + rs.getString(1)%>" class="btn btn-success btn-sm">Change Password</a>
                          </td>
                          <% if (!"Admin".equals(name)) { %>
                          <td style="width:40%">
                            <a href="<%= "account_del.jsp?id=" + rs.getString(1)%>" class="btn btn-default btn-sm">Delete Account</a>
                          </td>
                          <% } %>
                        </tr>
                        <% } %>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
              <%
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
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <footer>
    <hr>
    <div class="copyright">
      <center>
        <p>Designed by: <a href="http://www.kdtechnology.in" target="_blank">K D Technology</a></p>
        <p>&copy; Copyright @ 2016</p>
      </center>
    </div>
  </footer>

  <script src="http://code.jquery.com/jquery-2.1.1.min.js"></script>
  <script src="js/bootstrap_3.3.5_js_bootstrap.min.js"></script>
</body>
</html>
