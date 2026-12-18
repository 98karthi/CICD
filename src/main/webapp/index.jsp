<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.example.GreetingService" %>
<!DOCTYPE html>
<html>
<head>
  <title>Sample Web App</title>
  <style>
    body { font-family: system-ui, sans-serif; max-width: 640px; margin: 4rem auto; }
    code { background: #eee; padding: 2px 6px; border-radius: 4px; }
  </style>
</head>
<body>
  <h1><%= new GreetingService().greet(request.getParameter("name")) %></h1>
  <p>Deployed to Apache Tomcat through a CI/CD pipeline.</p>
  <ul>
    <li><a href="hello?name=Tomcat">/hello?name=Tomcat</a></li>
    <li><a href="health">/health</a></li>
  </ul>
  <p>Server: <code><%= application.getServerInfo() %></code></p>
</body>
</html>
