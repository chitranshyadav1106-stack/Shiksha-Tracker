<%@ page import="java.sql.*" %>

<%

String id = request.getParameter("id");

String status =
request.getParameter("status");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con =
    DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/attendance_system",
    "root",
    "chotu@123"
    );

    PreparedStatement ps =
    con.prepareStatement(
    "UPDATE attendance SET status=? WHERE attendance_id=?"
    );

    ps.setString(1,status);

    ps.setString(2,id);

    ps.executeUpdate();

    response.sendRedirect("viewAttendance.jsp");

}catch(Exception e){
    out.println(e);
}

%>