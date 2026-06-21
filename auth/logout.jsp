<%@page contentType="text/html" import="java.util.*"%>
<%@page import="java.sql.*"%>
<%@ include file="ConnectionProvider.jsp"%>
<link href="img/favicon.ico" rel="icon" type="image/x-icon">
<%
  String new_user = (String) session.getAttribute("user_id");
  response.setHeader("Cache-Control", "no-cache");
  response.setHeader("Cache-Control", "no-store");
  response.setDateHeader("Expires", 0);
  response.setHeader("Pragma", "no-cache");

  if (session.getAttribute("user_id") == null) {
    session.setAttribute("user_id", null);
    out.print("you have already been logged out <a href=\"index.jsp\">Back to Login</a>");
  } else {
    session.setAttribute("user_id", null);
    out.print("you have now been logged out <a href=\"index.jsp\">Back to Login</a>");
  }

  if (session != null) {
    session.invalidate();
    response.sendRedirect("index.jsp");
  } else {
    session.invalidate();
    response.sendRedirect("index.jsp");
  }
%>
<script language="javascript">
  function disableBackButton() { window.history.forward(); }
  setTimeout("disableBackButton()", 0);
</script>
