import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class AddTeacherServlet extends HttpServlet{

protected void doPost(
HttpServletRequest request,
HttpServletResponse response)

throws ServletException, IOException{

String teacherName=
request.getParameter("teacher_name");

String subjectName=
request.getParameter("subject_name");

String className=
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

"insert into teachers(teacher_name,subject_name,class_name) values(?,?,?)"

);

ps.setString(1,teacherName);
ps.setString(2,subjectName);
ps.setString(3,className);

ps.executeUpdate();

response.sendRedirect("manageTeachers.jsp");

}catch(Exception e){

response.getWriter().println(e);

}

}

}