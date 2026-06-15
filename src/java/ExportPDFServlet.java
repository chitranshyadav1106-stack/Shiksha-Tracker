import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class ExportPDFServlet extends HttpServlet {

protected void doGet(
HttpServletRequest request,
HttpServletResponse response)

throws ServletException, IOException {

response.setContentType("text/html");

PrintWriter out=response.getWriter();

out.println("<html>");
out.println("<head>");

out.println("<title>Attendance PDF Report</title>");

out.println("<style>");

out.println("body{font-family:Arial;padding:30px;}");

out.println("table{width:100%;border-collapse:collapse;}");

out.println("th,td{border:1px solid black;padding:10px;text-align:center;}");

out.println("h1{color:orange;}");

out.println("</style>");

out.println("</head>");

out.println("<body>");

out.println("<h1>Attendance Report</h1>");

out.println("<table>");

out.println("<tr>");

out.println("<th>ID</th>");
out.println("<th>Roll No</th>");
out.println("<th>Student Name</th>");
out.println("<th>Class</th>");
out.println("<th>Status</th>");
out.println("<th>Date</th>");

out.println("</tr>");

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/attendance_system",
"root",
"chotu@123"
);

PreparedStatement ps=
con.prepareStatement(
"select * from attendance"
);

ResultSet rs=ps.executeQuery();

while(rs.next()){

out.println("<tr>");

out.println("<td>"+rs.getInt("id")+"</td>");

out.println("<td>"+rs.getString("roll_no")+"</td>");

out.println("<td>"+rs.getString("student_name")+"</td>");

out.println("<td>"+rs.getString("class_name")+"</td>");

out.println("<td>"+rs.getString("status")+"</td>");

out.println("<td>"+rs.getString("attendance_date")+"</td>");

out.println("</tr>");

}

}catch(Exception e){

out.println(e);

}

out.println("</table>");

out.println("<br><br>");

out.println("<button onclick='window.print()'>");

out.println("Download PDF");

out.println("</button>");

out.println("</body>");
out.println("</html>");

}

}