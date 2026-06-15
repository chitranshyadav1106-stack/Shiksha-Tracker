<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>Send Alerts</title>

<link rel="stylesheet" href="dashboard.css">

</head>

<body>

<div class="main">

<h1>Low Attendance Alerts</h1>

<div class="attendance-box">

<table>

<tr>

<th>Roll No</th>
<th>Name</th>
<th>Class</th>
<th>Attendance %</th>
<th>Alert</th>

</tr>

<%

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
"select * from attendance_summary where attendance_percentage < 75"
);

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getString("roll_no")%></td>

<td><%=rs.getString("student_name")%></td>

<td><%=rs.getString("class_name")%></td>

<td style="color:red;font-weight:bold;">
<%=rs.getInt("attendance_percentage")%>%
</td>

<td>

<a href="SendAlertServlet?id=<%=rs.getInt("id")%>">

<button class="submit-btn">

Send Alert

</button>

</a>

</td>

</tr>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</table>

</div>

</div>

</body>
</html>