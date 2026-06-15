import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class SendAlertServlet extends HttpServlet{

protected void doGet(
HttpServletRequest request,
HttpServletResponse response)

throws ServletException,IOException{

int id=
Integer.parseInt(
request.getParameter("id")
);

response.setContentType("text/html");

PrintWriter out=response.getWriter();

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
"select * from attendance_summary where id=?"
);

ps.setInt(1,id);

ResultSet rs=ps.executeQuery();

if(rs.next()){

out.println("<html>");

out.println("<head>");

out.println("<title>Alert Sent</title>");

out.println("<link rel='stylesheet' href='dashboard.css'>");

out.println("</head>");

out.println("<body>");

out.println("<div class='main'>");

out.println("<div class='attendance-box'>");

out.println("<h1 style='color:#ff6600;'>Alert Sent Successfully</h1>");

out.println("<br>");

out.println("<h2>Student Name : "
+rs.getString("student_name")
+"</h2>");

out.println("<h2>Roll No : "
+rs.getString("roll_no")
+"</h2>");

out.println("<h2>Class : "
+rs.getString("class_name")
+"</h2>");

out.println("<h2 style='color:red;'>Attendance : "
+rs.getInt("attendance_percentage")
+"%</h2>");

out.println("<br>");

out.println("<a href='sendAlerts.jsp'>");

out.println("<button class='submit-btn'>");

out.println("Back");

out.println("</button>");

out.println("</a>");

out.println("</div>");

out.println("</div>");

out.println("</body>");

out.println("</html>");

}

}catch(Exception e){

out.println(e);

}

}

}