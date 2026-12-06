<%@ page import="java.sql.*" %>
<html><body style="font-family:Arial;margin:40px">
<h2>All Student Marks</h2>
<table border="1" cellpadding="8" style="border-collapse:collapse">
<tr style="background:#1b365d;color:white"><th>ID</th><th>Student ID</th><th>Name</th><th>Subject</th><th>Marks</th></tr>
<%
try {
  Class.forName("com.mysql.cj.jdbc.Driver");
  Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/mark_management","root","");
  ResultSet r = c.createStatement().executeQuery("SELECT * FROM studentmarks");
  while(r.next()){
%>
<tr><td><%=r.getInt(1)%></td><td><%=r.getString(2)%></td><td><%=r.getString(3)%></td><td><%=r.getString(4)%></td><td><%=r.getInt(5)%></td></tr>
<% } c.close(); } catch(Exception e){ out.println(e); } %>
</table><br><a href="index.jsp">Back to Dashboard</a></body></html>
