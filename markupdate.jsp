<%@ page import="java.sql.*" %>
<html><body style="font-family:Arial;margin:40px">
<h2>Update Student Marks</h2>
<form method="post">
  Student ID: <input name="student_id" required><br><br>
  Subject: <input name="subject" required><br><br>
  New Marks (0-100): <input name="marks" required><br><br>
  <input type="submit" value="Update Marks">
</form>
<%
if("POST".equalsIgnoreCase(request.getMethod())){
  try {
    int m = Integer.parseInt(request.getParameter("marks").trim());
    if(m < 0 || m > 100){
      out.println("<p style='color:red'>Error: Invalid range (0-100)!</p>");
    } else {
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/mark_management","root","");
      PreparedStatement p = c.prepareStatement("UPDATE studentmarks SET marks=? WHERE student_id=? AND subject=?");
      p.setInt(1,m); p.setString(2,request.getParameter("student_id")); p.setString(3,request.getParameter("subject"));
      int u = p.executeUpdate(); c.close();
      out.println(u > 0 ? "<p style='color:green'>Record Updated!</p>" : "<p style='color:orange'>Record not found.</p>");
    }
  } catch(Exception e){ out.println(e); }
}
%>
<br><a href="index.jsp">Back to Dashboard</a></body></html>
