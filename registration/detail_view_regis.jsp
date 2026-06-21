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
  <title>View Detail | Xtreme Fitness</title>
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
        <a href="#registration" class="btn btn-success btn-lg">View Detail</a>
      </div>
    </div>
  </div>

  <%
    String submit = request.getParameter("id");
    String serial_id = "", enquiry_date = "", name = "", address = "", mob = "";
    String running_plan = "", amount = "", nxtdue = "", desc = "";
    SimpleDateFormat sdf = new SimpleDateFormat("dd-MM-yyyy");
    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet rs2 = null;
    try {
      Class.forName(DRIVER);
      con = DriverManager.getConnection(CONNECTION_URL, SYSTEM, PASSWORD);
      pstmt = con.prepareStatement("select * from xtreme_registration where s_id = ?");
      pstmt.setString(1, submit);
      rs2 = pstmt.executeQuery();
      con.commit();
      while (rs2.next()) {
        serial_id = rs2.getString(1);
        enquiry_date = sdf.format(rs2.getDate(5));
        name = rs2.getString(2);
        address = rs2.getString(3);
        mob = rs2.getString(4);
        running_plan = rs2.getString(6);
        amount = rs2.getString(7);
        nxtdue = sdf.format(rs2.getDate(8));
        desc = rs2.getString(9);
      }
  %>
  <div class="well">
    <div class="container">
      <div class="page-header" id="enquiry">
        <section>
          <div class="row">
            <div class="col-lg-2"></div>
            <div class="col-lg-8">
              <div class="panel panel-warning">
                <div class="panel-heading" id="registration">
                  <h3>
                    <span class="glyphicon glyphicon-list-alt"></span> View Registration:
                    <small style="color:white">Customer Name: <%= name%></small>
                    <div class="btn-group">
                      <div class="col-lg-3">
                        <a data-toggle="modal" href="#modal-table" class="btn btn-default btn-sm">Delete Record</a>
                      </div>
                    </div>
                  </h3>
                  <div id="modal-table" class="modal fade bs-modal-md" tabindex="-1" role="dialog" aria-hidden="false">
                    <div class="modal-dialog modal-md">
                      <div class="modal-content">
                        <div class="selectmodal">
                          <div class="modal-header">
                            <button type="button" class="close" data-dismiss="modal" aria-hidden="true">&times;</button>
                            <h4><span class="glyphicon glyphicon-warning-sign"></span> Warning!</h4>
                          </div>
                        </div>
                        <div class="modal-body">
                          <p>Are you sure, you want to delete this record?</p>
                        </div>
                        <div class="modal-footer">
                          <a href="<%= "regis_record_del.jsp?id=" + submit%>" class="btn btn-default" role="button">Yes</a>
                          <button type="button" class="btn btn-default" data-dismiss="modal">No</button>
                        </div>
                      </div>
                    </div>
                  </div>
                </div>
                <div class="panel-body">
                  <form data-toggle="validator" role="form" action="detail_view_update.jsp" method="post" class="form-horizontal">
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-5">
                        <div class="form-group">
                          <input type="hidden" name="serial_id" value="<%= serial_id%>">
                          <label class="control-label">Date of Joining:</label>
                          <input type="text" class="form-control" name="date" value="<%= enquiry_date%>" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <label class="control-label">Customer Name:</label>
                          <input type="text" class="form-control" name="customername" value="<%= name%>" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <label>Address:</label>
                          <input type="text" class="form-control input-lg" name="address" value="<%= address%>" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <label>Mobile no:</label>
                          <input type="number" name="mob" class="form-control" value="<%= mob%>" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <label>Running Plan:</label>
                          <input type="text" class="form-control" name="plan" value="<%= running_plan%>" readonly required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <label>Paid Amount (Rs):</label>
                          <input type="text" class="form-control" value="<%= amount%>" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <p>&nbsp;&nbsp;&nbsp;&nbsp;Next Due Date:</p>
                          <input type="text" class="form-control" name="nxtdue" value="<%= nxtdue%>" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group" id="C">
                          <hr>
                          <p>&nbsp;&nbsp;&nbsp;&nbsp;Next Plan:</p>
                          <label class="radio-inline"><input type="radio" name="country" value="30" required> 1 Month</label>
                          <label class="radio-inline"><input type="radio" name="country" value="90" required> 3 Months</label>
                          <label class="radio-inline"><input type="radio" name="country" value="180" required> 6 Months</label>
                          <label class="radio-inline"><input type="radio" name="country" value="365" required> 1 Year</label>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-4"></div>
                      <div class="col-xs-4">
                        <div class="form-group">
                          <hr>
                          <p>&nbsp;&nbsp;&nbsp;&nbsp;Enter Amount (Rs):</p>
                          <input type="number" class="form-control" placeholder="Amount" name="amount" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-2"></div>
                      <div class="col-xs-9">
                        <div class="form-group" id="F">
                          <label>Counselor Remarks:</label>
                          <input type="text" class="form-control input-lg" name="desc" value="<%= desc%>" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <button type="submit" class="btn btn-info btn-block">
                            <span class="glyphicon glyphicon-send"></span> Update
                          </button>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-4"></div>
                      <div class="col-xs-4">
                        <div class="form-group">
                          <a href="view_regis.jsp" class="btn btn-info btn-block">
                            <span class="glyphicon glyphicon-circle-arrow-left"></span> Back
                          </a>
                        </div>
                      </div>
                    </div>
                  </form>
                </div>
              </div>
            </div>
          </div>
        </section>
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
