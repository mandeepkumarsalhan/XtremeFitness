<%@ page import="java.util.Date,java.text.SimpleDateFormat,java.text.ParseException"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.io.*"%>
<%@ page contentType="text/html"%>
<%@ page import="java.util.Calendar"%>
<%@ include file="ConnectionProvider.jsp"%>
<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Money Collection | Xtreme Fitness</title>
  <script src="js/prefixfree.min.js"></script>
  <link rel="stylesheet" href="css/bootstrap.min.css">
  <link rel="stylesheet" href="css/welcome.css">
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
              <li><a href="moneycal.jsp">Money Calculator</a></li>
              <li class="divider"></li>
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
        <a href="#registration" class="btn btn-success btn-lg">Collected Money</a>
      </div>
    </div>
  </div>

  <div class="well">
    <div class="container">
      <div class="page-header" id="enquiry">
        <section>
          <%
            String fromDate = request.getParameter("from_date");
            String toDate = request.getParameter("to_date");
            String from_modDate = "", to_modDate = "";
            Connection con = null;

            SimpleDateFormat format = new SimpleDateFormat("yyyy-MM-dd");
            Date fromdate1 = format.parse(fromDate);
            SimpleDateFormat fromdateformat = new SimpleDateFormat("dd-MM-yyyy");
            String fromFormatedDate = fromdateformat.format(fromdate1);

            Calendar fromCal = Calendar.getInstance();
            SimpleDateFormat join_date = new SimpleDateFormat("dd-MM-yyyy");
            Date date1 = join_date.parse(fromFormatedDate);
            fromCal.setTime(date1);
            fromCal.add(Calendar.DAY_OF_YEAR, 0);
            from_modDate = join_date.format(fromCal.getTime());
            SimpleDateFormat join_dte_sim = new SimpleDateFormat("dd-MM-yyyy");
            java.sql.Date from_dtee = new java.sql.Date(join_dte_sim.parse(from_modDate).getTime());

            SimpleDateFormat format2 = new SimpleDateFormat("yyyy-MM-dd");
            Date todate1 = format2.parse(toDate);
            SimpleDateFormat todateformat = new SimpleDateFormat("dd-MM-yyyy");
            String toFormatedDate = todateformat.format(todate1);

            Calendar toCal = Calendar.getInstance();
            SimpleDateFormat join_date2 = new SimpleDateFormat("dd-MM-yyyy");
            Date date2 = join_date.parse(toFormatedDate);
            toCal.setTime(date2);
            toCal.add(Calendar.DAY_OF_YEAR, 0);
            to_modDate = join_date2.format(toCal.getTime());
            SimpleDateFormat join_dte_sim2 = new SimpleDateFormat("dd-MM-yyyy");
            java.sql.Date to_dtee = new java.sql.Date(join_dte_sim2.parse(to_modDate).getTime());

            PreparedStatement pstmt = null;
            ResultSet rs = null;
            try {
              Class.forName(DRIVER);
              con = DriverManager.getConnection(CONNECTION_URL, SYSTEM, PASSWORD);
              pstmt = con.prepareStatement("select sum(amount) from xtreme_registration");
              rs = pstmt.executeQuery();
          %>
          <div class="row">
            <div class="col-lg-1"></div>
            <div class="col-lg-12">
              <div class="panel panel-warning">
                <div class="panel-heading" id="registration">
                  <h3><span class="glyphicon glyphicon-euro"></span> Money Collection</h3>
                </div>
                <div class="panel-body">
                  <div class="well">
                    <div class="container">
                      <div class="col-md-10">
                        <table id="mytable" class="table table-hover">
                          <thead>
                            <tr>
                              <th>Total Collection (Rs.)</th>
                            </tr>
                          </thead>
                          <tbody>
                            <% while (rs.next()) { %>
                            <tr>
                              <td><%= rs.getString(1)%></td>
                            </tr>
                            <% } %>
                          </tbody>
                        </table>
                      </div>
                    </div>
                  </div>
                </div>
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
        </section>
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

  <script type="text/javascript">
    function preventBack() { window.history.forward(); }
    setTimeout("preventBack()", 10);
    window.onunload = function() { null };
  </script>
  <script src="http://code.jquery.com/jquery-2.1.1.min.js"></script>
  <script src="js/bootstrap_3.3.5_js_bootstrap.min.js"></script>
</body>
</html>
