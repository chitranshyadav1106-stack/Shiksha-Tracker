import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/LoadStudentsServlet")

public class LoadStudents extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)

            throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        String className = request.getParameter("className");

        try {

            Connection con = DBConnection.getConnection();

            String query =
            "SELECT * FROM students WHERE class_name=?";

            PreparedStatement pst = con.prepareStatement(query);

            pst.setString(1, className);

            ResultSet rs = pst.executeQuery();

            while(rs.next()) {

                int id = rs.getInt("id");

                String roll = rs.getString("roll_no");

                String name = rs.getString("student_name");

                out.println(

                "<tr>" +

                "<td>" + roll + "</td>" +

                "<td>" + name + "</td>" +

                "<td>" +

                "<div class='attendance-options'>" +

                "<label>" +
                "<input type='radio' name='student"+id+"' value='Present'> Present" +
                "</label>" +

                "<label>" +
                "<input type='radio' name='student"+id+"' value='Absent'> Absent" +
                "</label>" +

                "<label>" +
                "<input type='radio' name='student"+id+"' value='Leave'> Leave" +
                "</label>" +

                "</div>" +

                "</td>" +

                "</tr>"

                );

            }

        }

        catch(Exception e){

            out.println(e);

        }

    }

}