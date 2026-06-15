import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/AddStudentServlet")

public class AddStudent extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)

            throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        String rollNo =
        request.getParameter("rollNo");

        String studentName =
        request.getParameter("studentName");

        String className =
        request.getParameter("className");

        try {

            Connection con =
            DBConnection.getConnection();

            String query =

            "INSERT INTO students(roll_no,student_name,class_name) VALUES(?,?,?)";

            PreparedStatement pst =
            con.prepareStatement(query);

            pst.setString(1, rollNo);

            pst.setString(2, studentName);

            pst.setString(3, className);

            pst.executeUpdate();

            out.println(

            "<h2>Student Added Successfully ✅</h2>"

            );

        }

        catch(Exception e){

            out.println(e);

        }

    }

}