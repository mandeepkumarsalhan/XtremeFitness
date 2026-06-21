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
  String AUSERNAME = request.getParameter("admin_user");
  String AMOB = request.getParameter("admin_mob");
  String AUSERID = request.getParameter("admin_userid");
  String APASSWORD = request.getParameter("password");
  Connection con = null;
  PreparedStatement ps = null;
  try {
    Class.forName(DRIVER);
    con = DriverManager.getConnection(CONNECTION_URL, SYSTEM, PASSWORD);
    ps = con.prepareStatement("insert into xtreme_userpwd values(admin_serialid.nextval,?,?,?,?)");
    con.setAutoCommit(false);
    ps.setString(1, AUSERNAME);
    ps.setString(2, AMOB);
    ps.setString(3, AUSERID);
    ps.setString(4, APASSWORD);
    ps.executeUpdate();
    con.commit();
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Sign Up | Xtreme Fitness</title>
  <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Roboto:400,100,300,500,700,900">
  <link rel="stylesheet" href="http://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css">
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <div class="pen-title"></div>
  <div class="module form-module">
    <div class="toggle"><i class="fa fa-times fa-pencil"></i></div>
    <div class="form">
      <h2>You are successfully registered</h2>
      <form action="signup.jsp" method="post">
        <button>OK</button>
      </form>
    </div>
  </div>
  <script src="http://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js"></script>
  <script type="text/javascript">
    function preventBack() { window.history.forward(); }
    setTimeout("preventBack()", 10);
    window.onunload = function() { null };
  </script>
</body>
</html>
<%
  } catch (SQLException e2) {
    out.println(e2);
  } finally {
    try {
      if (con != null) { ps.close(); con.close(); con = null; }
    } catch (SQLException e) {
      out.println(e);
    }
  }
%>
