<%@ page import="java.sql.*" %>
<html><body style="font-family:Arial;margin:40px">
<h2>Add Student Marks</h2>
<form method="post">
  Student ID: <input name="student_id" required><br><br>
  Student Name: <input name="student_name" required><br><br>
  Subject: <input name="subject" required><br><br>
  Marks (0-100): <input name="marks" required><br><br>
  <input type="submit" value="Save Marks">
</form>
<%
if("POST".equalsIgnoreCase(request.getMethod())){
  try {
    int m = Integer.parseInt(request.getParameter("marks").trim());
    if(m < 0 || m > 100){
      out.println("<p style='color:red'>Error: Marks must be between 0 and 100!</p>");
    } else {
      Class.forName("com.mysql.cj.jdbc.Driver");
      Connection c = DriverManager.getConnection("jdbc:mysql://localhost:3306/mark_management","root","");
      ResultSet rs = c.createStatement().executeQuery("SELECT IFNULL(MAX(id),0)+1 FROM studentmarks");
      rs.next(); int nextId = rs.getInt(1);
      PreparedStatement p = c.prepareStatement("INSERT INTO studentmarks(id,student_id,student_name,subject,marks) VALUES(?,?,?,?,?)");
      p.setInt(1,nextId);
      p.setString(2,request.getParameter("student_id"));
      p.setString(3,request.getParameter("student_name"));
      p.setString(4,request.getParameter("subject"));
      p.setInt(5,m);
      p.executeUpdate(); c.close();
      out.println("<p style='color:green'>Record Added Successfully!</p>");
    }
  } catch(NumberFormatException e){
    out.println("<p style='color:red'>Error: Marks must be numeric!</p>");
  } catch(Exception ex){
    out.println("<p style='color:red'>Error: " + ex.getMessage() + "</p>");
  }
}
%>
<br><a href="index.jsp">Back to Dashboard</a></body></html>
