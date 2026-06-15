import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class StudentPDFServlet extends HttpServlet {

protected void doGet(
HttpServletRequest request,
HttpServletResponse response)

throws ServletException, IOException {

int id=Integer.parseInt(
request.getParameter("id")
);

response.setContentType("text/html");

PrintWriter out=response.getWriter();

out.println("<html>");
out.println("<head>");

out.println("<title>Student Report</title>");

out.println("<style>");

out.println("body{font-family:Arial;padding:30px;}");

out.println("table{width:60%;border-collapse:collapse;}");

out.println("th,td{border:1px solid black;padding:10px;}");

out.println("h1{color:orange;}");

out.println("</style>");

out.println("</head>");

out.println("<body>");

out.println("<h1>Student Attendance Report</h1>");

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
"select * from attendance where id=?"
);

ps.setInt(1,id);

ResultSet rs=ps.executeQuery();

if(rs.next()){

out.println("<table>");

out.println("<tr><th>Roll No</th><td>"+rs.getString("roll_no")+"</td></tr>");

out.println("<tr><th>Student Name</th><td>"+rs.getString("student_name")+"</td></tr>");

out.println("<tr><th>Class</th><td>"+rs.getString("class_name")+"</td></tr>");

out.println("<tr><th>Status</th><td>"+rs.getString("status")+"</td></tr>");

out.println("<tr><th>Date</th><td>"+rs.getString("attendance_date")+"</td></tr>");

out.println("</table>");

}

}catch(Exception e){

out.println(e);

}

out.println("<br><br>");

out.println("<button onclick='window.print()'>");

out.println("Download PDF");

out.println("</button>");

out.println("</body>");
out.println("</html>");

}

}