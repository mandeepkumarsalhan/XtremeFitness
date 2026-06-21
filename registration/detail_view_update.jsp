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
  String serial = request.getParameter("serial_id");
  String cust = request.getParameter("customername");
  String add = request.getParameter("address");
  String mob = request.getParameter("mob");
  String dat = request.getParameter("date");
  String nextdue = request.getParameter("nxtdue");
  String plan = request.getParameter("country");
  String amount = request.getParameter("amount");
  String description = request.getParameter("desc");
  String nextDate = "", joinDattee = "";

  SimpleDateFormat formate = new SimpleDateFormat("dd-MM-yyyy");
  Date dt = formate.parse(dat);
  SimpleDateFormat Applyformate = new SimpleDateFormat("dd-MM-yyyy");
  String dob = Applyformate.format(dt);

  Calendar today1 = Calendar.getInstance();
  SimpleDateFormat join_date = new SimpleDateFormat("dd-MM-yyyy");
  Date date1 = join_date.parse(dob);
  today1.setTime(date1);
  today1.add(Calendar.DAY_OF_YEAR, 0);
  joinDattee = join_date.format(today1.getTime());
  SimpleDateFormat join_dte_sim = new SimpleDateFormat("dd-MM-yyyy");
  java.sql.Date join_dtee = new java.sql.Date(join_dte_sim.parse(joinDattee).getTime());

  SimpleDateFormat new_df = new SimpleDateFormat("dd-MM-yyyy");
  Date new_dte = new_df.parse(nextdue);
  SimpleDateFormat new_df2 = new SimpleDateFormat("dd-MM-yyyy");
  String new_dte2 = new_df2.format(new_dte);

  int gym_plan = Integer.parseInt(plan);
  Calendar today = Calendar.getInstance();
  SimpleDateFormat format = new SimpleDateFormat("dd-MM-yyyy");
  Date date = format.parse(new_dte2);
  today.setTime(date);
  today.add(Calendar.DAY_OF_YEAR, gym_plan);
  nextDate = format.format(today.getTime());
  SimpleDateFormat nxtDattte = new SimpleDateFormat("dd-MM-yyyy");
  java.sql.Date nxt_dtaa = new java.sql.Date(nxtDattte.parse(nextDate).getTime());

  String eng_plan = "";
  if (gym_plan == 30) eng_plan = "1 month";
  if (gym_plan == 90) eng_plan = "3 months";
  if (gym_plan == 180) eng_plan = "6 months";
  if (gym_plan == 365) eng_plan = "1 year";

  Connection con = null;
  try {
    Class.forName(DRIVER);
    con = DriverManager.getConnection(CONNECTION_URL, SYSTEM, PASSWORD);
    PreparedStatement pstmt = con.prepareStatement(
      "update xtreme_registration set cus_nam=?,address=?,mob=?,doj=?,running_plan=?,amount=?,nxt_due=?,couch_desc=? where s_id=?");
    pstmt.setString(1, cust);
    pstmt.setString(2, add);
    pstmt.setString(3, mob);
    pstmt.setDate(4, join_dtee);
    pstmt.setString(5, eng_plan);
    pstmt.setInt(6, Integer.parseInt(amount));
    pstmt.setDate(7, nxt_dtaa);
    pstmt.setString(8, description);
    pstmt.setInt(9, Integer.parseInt(serial));
    con.setAutoCommit(false);
    pstmt.executeUpdate();
    con.commit();
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Update Record | Xtreme Fitness</title>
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
      <h2>Data has been successfully updated.....</h2>
      <form action="view_regis.jsp" method="post">
        <div class="col-xs-5">
          <button type="submit" class="btn btn-success btn-block">OK</button>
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
      <form action="view_regis.jsp" method="post">
        <div class="col-xs-5">
          <button type="submit" class="btn btn-success btn-block">OK</button>
        </div>
      </form>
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
