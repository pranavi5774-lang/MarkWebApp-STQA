<%@ page import="java.sql.*" %>
<html><body style="font-family:Arial;margin:40px">
<h2>Delete Student Marks</h2>
<form method="post">
  Student ID (Dummy only, e.g. STQA_2026_01): <input name="student_id" required><br><br>
  <input type="submit" value="Delete Record">
</form>
<%
if("POST".equalsIgnoreCase(request.getMethod())){
  try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/mark_management","root","");
    PreparedStatement p = c.prepareStatement("DELETE FROM studentmarks WHERE student_id=?");
    p.setString(1,request.getParameter("student_id"));
    int del = p.executeUpdate(); c.close();
    out.println(del > 0 ? "<p style='color:green'>Record Deleted!</p>" : "<p style='color:orange'>Record not found.</p>");
  } catch(Exception e){ out.println(e); }
}
%>
<br><a href="index.jsp">Back to Dashboard</a></body></html>
