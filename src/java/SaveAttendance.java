import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class SaveAttendance extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String date = request.getParameter("date");
        String className = request.getParameter("class_name");

        String[] rollNos =
                request.getParameterValues("roll_no");

        String[] studentNames =
                request.getParameterValues("student_name");

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con =
            DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/attendance_system",
            "root",
            "chotu@123"
            );

            PreparedStatement ps =
            con.prepareStatement(

            "insert into attendance " +
            "(roll_no,student_name,class_name,date,status) " +
            "values(?,?,?,?,?)"

            );

            for(int i=0; i<rollNos.length; i++){

                String rollNo = rollNos[i];

                String status =
                request.getParameter("status_" + rollNo);

                ps.setString(1, rollNo);

                ps.setString(2, studentNames[i]);

                ps.setString(3, className);

                ps.setString(4, date);

                ps.setString(5, status);

                ps.executeUpdate();
            }

            response.sendRedirect("viewAttendance.jsp");

        } catch(Exception e){

            out.println(e);

        }
    }
}