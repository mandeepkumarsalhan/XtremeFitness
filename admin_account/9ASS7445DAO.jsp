<%@page contentType="text/html" import="java.util.*"%>
<%@page import="java.sql.*"%>
<%@ page import="java.util.Date,java.text.SimpleDateFormat,java.text.ParseException"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.io.*"%>
<%@ include file="ConnectionProvider.jsp"%>
<link href="img/favicon.ico" rel="icon" type="image/x-icon">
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
  String id = request.getParameter("id");
  String pass = request.getParameter("password");
  Connection con = null;
  Statement stmt = null;
  try {
    Class.forName(DRIVER);
    con = DriverManager.getConnection(CONNECTION_URL, SYSTEM, PASSWORD);
    stmt = con.createStatement();
    con.setAutoCommit(false);
    stmt.executeUpdate("update xtreme_userpwd set password='" + pass + "' where id ='" + id + "'");
    con.commit();
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Change Password | Xtreme Fitness</title>
  <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Roboto:400,100,300,500,700,900">
  <link rel="stylesheet" href="http://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css">
  <link rel="stylesheet" href="css/style.css">
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/welcome.css">
</head>
<body>
  <div class="pen-title"></div>
  <div class="module form-module">
    <div class="toggle"><i class="fa fa-times fa-pencil"></i></div>
    <div class="form">
      <h2>Password Change Successfully.....</h2>
      <a href="admin_home.jsp" class="btn btn-success btn-sm">OK</a>
    </div>
  </div>
  <script src="http://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js"></script>
  <script src="js/bootstrap_3.3.5_js_bootstrap.min.js"></script>
</body>
</html>
<%
  } catch (Exception e2) {
    con.rollback();
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Error | Xtreme Fitness</title>
  <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Roboto:400,100,300,500,700,900">
  <link rel="stylesheet" href="http://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css">
  <link rel="stylesheet" href="css/style.css">
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/welcome.css">
</head>
<body>
  <div class="pen-title"></div>
  <div class="module form-module">
    <div class="toggle"><i class="fa fa-times fa-pencil"></i></div>
    <div class="form">
      <h2><%= e2%></h2>
      <a href="admin_home.jsp" class="btn btn-success btn-sm">OK</a>
    </div>
  </div>
  <script src="http://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js"></script>
  <script src="js/bootstrap_3.3.5_js_bootstrap.min.js"></script>
</body>
</html>
<%
  } finally {
    try {
      if (con != null) { con.close(); con = null; }
    } catch (SQLException e) {
      out.println(e);
    }
  }
%>
