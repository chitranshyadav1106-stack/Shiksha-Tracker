import java.io.*;
import javax.servlet.*;
import javax.servlet.http.*;
import java.sql.*;

public class UpdateSchemeServlet extends HttpServlet {

    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)

            throws ServletException, IOException {

        int id =
                Integer.parseInt(
                        request.getParameter("id")
                );

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con =
                    DriverManager.getConnection(
                            "jdbc:mysql://localhost:3306/attendance_system",
                            "root",
                            "chotu@123"
                    );

            // CURRENT STATUS FETCH

            PreparedStatement ps1 =
                    con.prepareStatement(
                            "select eligibility_status from govt_schemes where id=?"
                    );

            ps1.setInt(1, id);

            ResultSet rs = ps1.executeQuery();

            String status = "";

            if (rs.next()) {

                status = rs.getString("eligibility_status");

            }

            // TOGGLE STATUS

            String newStatus;

            if (status.equals("Eligible")) {

                newStatus = "Not Eligible";

            } else {

                newStatus = "Eligible";

            }

            // UPDATE DATABASE

            PreparedStatement ps2 =
                    con.prepareStatement(
                            "update govt_schemes set eligibility_status=? where id=?"
                    );

            ps2.setString(1, newStatus);

            ps2.setInt(2, id);

            ps2.executeUpdate();

            response.sendRedirect("govtSchemes.jsp");

        } catch (Exception e) {

            response.getWriter().println(e);

        }

    }

}