<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Welcome | Xtreme Fitness</title>
  <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Roboto:400,100,300,500,700,900">
  <link rel="stylesheet" href="http://maxcdn.bootstrapcdn.com/font-awesome/4.3.0/css/font-awesome.min.css">
  <link rel="stylesheet" href="css/index.css">
  <link href="img/favicon.ico" rel="icon" type="image/x-icon">
</head>
<body>
  <div class="pen-title">
    <h1>Welcome to Xtreme Fitness Gym</h1>
  </div>
  <div class="module form-module">
    <div class="toggle"><i class="fa fa-times fa-pencil"></i></div>
    <div class="form">
      <h2>Login to your account</h2>
      <form action="LoginProcess.jsp" method="post">
        <input type="text" placeholder="Username" name="admin_user"/>
        <input type="password" placeholder="Password" name="password"/>
        <button>Login</button>
      </form>
    </div>
  </div>
  <script src="http://cdnjs.cloudflare.com/ajax/libs/jquery/2.1.3/jquery.min.js"></script>
  <script type="text/javascript">
    function preventBack() { window.history.forward(); }
    setTimeout("preventBack()", 5);
    window.onunload = function() { null };
  </script>
</body>
</html>
