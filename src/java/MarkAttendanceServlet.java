import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class MarkAttendanceServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        try{

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/attendance_system",
                "root",
                "chotu@123"
            );

            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery("SELECT * FROM students");

            while(rs.next()){

                int studentId = rs.getInt("id");

                String status =
                request.getParameter("status_" + studentId);

                if(status != null){

                    PreparedStatement ps =
                    con.prepareStatement(
                    "INSERT INTO attendance(student_id,class_name,attendance_date,status) VALUES(?,?,CURDATE(),?)"
                    );

                    ps.setInt(1, studentId);

                    ps.setString(2,
                    rs.getString("class_name"));

                    ps.setString(3, status);

                    ps.executeUpdate();
                }
            }

            response.sendRedirect("teacherDashboard.jsp");

        }catch(Exception e){

            PrintWriter out = response.getWriter();

            out.println(e);
        }
    }
}