import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class AddStudentServlet extends HttpServlet{

protected void doPost(
HttpServletRequest request,
HttpServletResponse response)

throws ServletException, IOException{

String roll_no=
request.getParameter("roll_no");

String student_name=
request.getParameter("student_name");

String class_name=
request.getParameter("class_name");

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
"insert into students(roll_no,student_name,class_name) values(?,?,?)"
);

ps.setString(1,roll_no);
ps.setString(2,student_name);
ps.setString(3,class_name);

ps.executeUpdate();

response.sendRedirect("manageStudents.jsp");

}catch(Exception e){

response.getWriter().println(e);

}

}
}