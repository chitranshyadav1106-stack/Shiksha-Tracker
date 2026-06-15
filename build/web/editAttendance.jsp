<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>

<title>Edit Attendance</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<div class="edit-box">

<h1>Edit Attendance</h1>

<%

String id = request.getParameter("id");

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con =
    DriverManager.getConnection(
    "jdbc:mysql://localhost:3306/attendance_system",
    "root",
    "root"
    );

    PreparedStatement ps =
    con.prepareStatement(
    "SELECT * FROM attendance WHERE attendance_id=?"
    );

    ps.setString(1,id);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){

%>

<form action="updateAttendance.jsp" method="post">

<input type="hidden"
name="id"
value="<%= rs.getInt("attendance_id") %>">

<select name="status">

<option value="Present">Present</option>

<option value="Absent">Absent</option>

<option value="Leave">Leave</option>

</select>

<button type="submit" class="btn">
Update
</button>

</form>

<%
    }

}catch(Exception e){
    out.println(e);
}

%>

</div>

</body>
</html>