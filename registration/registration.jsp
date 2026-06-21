<%@page contentType="text/html" import="java.util.*"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Registration | Xtreme Fitness</title>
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
        <a href="#registration" class="btn btn-success btn-lg">Registration Form</a>
      </div>
    </div>
  </div>

  <div class="well">
    <div class="container">
      <div class="page-header" id="enquiry">
        <section>
          <div class="row">
            <div class="col-lg-2"></div>
            <div class="col-lg-8">
              <div class="panel panel-warning">
                <div class="panel-heading" id="registration">
                  <h3><span class="glyphicon glyphicon-list-alt"></span> Registration <small style="color:white">Form</small></h3>
                </div>
                <div class="panel-body">
                  <form data-toggle="validator" role="form" action="DAO.jsp" method="post" class="form-horizontal">
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-5">
                        <div class="form-group">
                          <label>&nbsp;&nbsp;&nbsp;Date:</label>
                          <%java.text.DateFormat df = new java.text.SimpleDateFormat("dd-MM-yyyy");%>
                          &nbsp;&nbsp;<%= df.format(new java.util.Date())%>
                          <hr>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <label for="inputName">Customer Name:</label>
                          <input type="text" class="form-control" id="inputName" placeholder="Name of Person" name="customername" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <label>Address:</label>
                          <input type="text" class="form-control input-lg" placeholder="House no" name="address" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <label>Mobile no:</label>
                          <input type="number" name="mob" class="form-control" placeholder="Mobile no" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <label>Date of Joining:</label>
                          <input type="date" class="form-control" name="date" required>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group" id="C">
                          <p>&nbsp;&nbsp;&nbsp;&nbsp;Gym Plan:</p>
                          <label class="radio-inline">
                            <input type="radio" name="country" value="30" required> 1 Month
                          </label>
                          <label class="radio-inline">
                            <input type="radio" name="country" value="90" required> 3 Months
                          </label>
                          <label class="radio-inline">
                            <input type="radio" name="country" value="180" required> 6 Months
                          </label>
                          <label class="radio-inline">
                            <input type="radio" name="country" value="365" required> 1 Year
                          </label>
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
                          <textarea class="form-control input-lg" placeholder="Type your view points..." name="desc" required></textarea>
                        </div>
                      </div>
                    </div>
                    <div class="row">
                      <div class="col-xs-3"></div>
                      <div class="col-xs-6">
                        <div class="form-group">
                          <button type="submit" class="btn btn-info btn-block">
                            <span class="glyphicon glyphicon-send"></span> Submit
                          </button>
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
