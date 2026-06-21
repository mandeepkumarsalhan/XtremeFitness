<%@page contentType="text/html" import="java.util.*"%>
<%@page import="java.sql.*"%>
<%@ page import="java.util.Date,java.text.SimpleDateFormat,java.text.ParseException"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.io.*"%>
<%@ include file="ConnectionProvider.jsp"%>
<link href="img/favicon.ico" rel="icon" type="image/x-icon">
<%
  String AUSERNAME = request.getParameter("admin_user");
  String APASSWORD = request.getParameter("password");
  String userdbName;
  String userdbPsw;
  int userId = 0;
  String ach_userName = null;
  boolean status = false;
  Connection con = null;
  PreparedStatement ps = null;
  ResultSet rs = null;

  if (AUSERNAME == null && APASSWORD == null || "".equals(AUSERNAME) && "".equals(APASSWORD)) {
%>
  <jsp:forward page="LoginError.jsp"/>
<%
  }
  try {
    Class.forName(DRIVER);
    con = DriverManager.getConnection(CONNECTION_URL, SYSTEM, PASSWORD);
    ps = con.prepareStatement("select * from xtreme_userpwd where user_id=? and password=?");
    ps.setString(1, AUSERNAME);
    ps.setString(2, APASSWORD);
    con.setAutoCommit(false);
    rs = ps.executeQuery();
    con.commit();
    status = rs.next();
    if (status) {
      ach_userName = rs.getString("username");
      userdbName = rs.getString("user_id");
      userdbPsw = rs.getString("password");
      userId = rs.getInt("id");
      if (AUSERNAME.equals(userdbName) && APASSWORD.equals(userdbPsw)) {
        session = request.getSession();
        session.setMaxInactiveInterval(30000);
        session.setAttribute("user_id", ach_userName);
        session.setAttribute("id", userId);
        session.setAttribute("original_id", userdbName);
        if (session.getAttribute("user_id") == null) {
          response.sendRedirect("logout.jsp");
          return;
        }
        if ("admin".equals(AUSERNAME)) {
          response.sendRedirect("admin_home.jsp");
        } else {
          response.sendRedirect("home.jsp");
        }
      }
    } else {
%>
  <jsp:forward page="LoginError.jsp"/>
<%
    }
  } catch (SQLException e2) {
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Error | Xtreme Fitness</title>
  <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Roboto:400,100,300,500,700,900">
  <link rel="stylesheet" href="http://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css">
  <link rel="stylesheet" href="css/index.css">
</head>
<body>
  <div class="pen-title"></div>
  <div class="module form-module">
    <div class="toggle"><i class="fa fa-times fa-pencil"></i></div>
    <div class="form">
      <h2><%= e2%></h2>
      <form action="index.jsp" method="post">
        <button>OK</button>
      </form>
    </div>
  </div>
  <script src="http://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js"></script>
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
