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
import javax.servlet.annotation.WebServlet;

@WebServlet("/LoginServlet")

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)

            throws ServletException, IOException {

        response.setContentType("text/html");

        PrintWriter out = response.getWriter();

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        try {

            Connection con = DBConnection.getConnection();

            String query =
            "SELECT * FROM users WHERE username=? AND password=? AND role=?";

            PreparedStatement pst = con.prepareStatement(query);

            pst.setString(1, username);
            pst.setString(2, password);
            pst.setString(3, role);

            ResultSet rs = pst.executeQuery();

            if(rs.next()) {


                if(role.equals("Teacher")) {

                    response.sendRedirect("teacher_dashboard.jsp");

                }

                else if(role.equals("Admin")) {

                    response.sendRedirect("admin_dashboard.jsp");

                }

                else {

                    response.sendRedirect("govt_dashboard.jsp");

                }

            }

            else {

                out.println("<h2>Invalid Username or Password</h2>");

            }

        }

        catch(Exception e){

            out.println(e);

        }

    }

}