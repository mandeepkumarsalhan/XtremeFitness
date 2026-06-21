<%@ page import="java.util.Date,java.text.SimpleDateFormat,java.text.ParseException"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.io.*"%>
<%@ page contentType="text/html"%>
<%@ page import="java.util.Calendar"%>
<%@ include file="ConnectionProvider.jsp"%>
<%@page import="java.sql.*"%>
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
  String serial_id = request.getParameter("id");
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Delete Account | Xtreme Fitness</title>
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
      <h2>Are you sure, you want to delete this account?</h2>
      <form action="" method="post">
        <div class="row">
          <div class="col-xs-5">
            <div class="form-group">
              <a href="<%= "account_deldao.jsp?id=" + serial_id%>" class="btn btn-success btn-block">Yes</a>
            </div>
          </div>
          <div class="col-xs-5">
            <div class="form-group">
              <a href="CHP4$$09345.jsp" class="btn btn-success btn-block">No</a>
            </div>
          </div>
        </div>
      </form>
    </div>
  </div>
  <script src="http://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js"></script>
  <script src="js/bootstrap_3.3.5_js_bootstrap.min.js"></script>
  <script type="text/javascript">
    function preventBack() { window.history.forward(); }
    setTimeout("preventBack()", 10);
    window.onunload = function() { null };
  </script>
</body>
</html>
