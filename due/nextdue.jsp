<%@page contentType="text/html" import="java.util.*"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Next Due Alert | Xtreme Fitness</title>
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
        <a href="#registration" class="btn btn-success btn-lg">Next Due Alert</a>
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
                  <h3><span class="glyphicon glyphicon-bell"></span> Next Due <small style="color:white">Alert</small></h3>
                </div>
                <div class="panel-body">
                  <form data-toggle="validator" role="form" action="nextdue_dao.jsp" method="post" class="form-horizontal">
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
                        <div class="form-group" id="A">
                          <hr>
                          <label>Choose Remaining Days:</label>
                          <select name="alert" class="form-control" required>
                            <option value="">--- Default ---</option>
                            <option value="5">5 Days</option>
                            <option value="4">4 Days</option>
                            <option value="3">3 Days</option>
                            <option value="2">2 Days</option>
                            <option value="1">1 Day</option>
                            <option value="0">Today</option>
                          </select>
                          <br>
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
