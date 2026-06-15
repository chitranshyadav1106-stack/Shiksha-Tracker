import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateSettingsServlet extends HttpServlet{

protected void doPost(
HttpServletRequest request,
HttpServletResponse response)

throws ServletException,IOException{

String systemName=
request.getParameter("system_name");

String adminEmail=
request.getParameter("admin_email");

int attendanceLimit=
Integer.parseInt(
request.getParameter("attendance_limit")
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

"update settings set system_name=?, admin_email=?, attendance_limit=? where id=1"

);

ps.setString(1,systemName);

ps.setString(2,adminEmail);

ps.setInt(3,attendanceLimit);

ps.executeUpdate();

response.sendRedirect("settings.jsp");

}catch(Exception e){

response.getWriter().println(e);

}

}

}