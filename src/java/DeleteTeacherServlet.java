import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class DeleteTeacherServlet extends HttpServlet{

protected void doGet(
HttpServletRequest request,
HttpServletResponse response)

throws ServletException, IOException{

int id=
Integer.parseInt(
request.getParameter("id")
);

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
"delete from teachers where id=?"
);

ps.setInt(1,id);

ps.executeUpdate();

response.sendRedirect("manageTeachers.jsp");

}catch(Exception e){

response.getWriter().println(e);

}

}

}