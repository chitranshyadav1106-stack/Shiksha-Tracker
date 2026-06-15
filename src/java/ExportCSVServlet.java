import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class ExportCSVServlet extends HttpServlet {

protected void doGet(
HttpServletRequest request,
HttpServletResponse response)

throws ServletException, IOException {

response.setContentType("text/csv");

response.setHeader(
"Content-Disposition",
"attachment; filename=attendance_report.csv"
);

PrintWriter out=response.getWriter();

out.println("Roll No,Student Name,Class,Status,Date");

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

out.println(

rs.getString("roll_no")+","+

rs.getString("student_name")+","+

rs.getString("class_name")+","+

rs.getString("status")+","+

rs.getString("attendance_date")

);

}

}catch(Exception e){

out.println(e);

}

}

}