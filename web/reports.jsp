<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>Attendance Reports</title>

<link rel="stylesheet" href="dashboard.css">

</head>

<body>

<div class="main">

<h1>Attendance Reports</h1>

<div class="attendance-box">

<table>

<tr>

<th>Roll No</th>
<th>Student Name</th>
<th>Class</th>
<th>Status</th>
<th>Date</th>
<th>PDF</th>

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
"select * from attendance"
);

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>

<%=rs.getString("roll_no")%>

</td>

<td>

<%=rs.getString("student_name")%>

</td>

<td>

<%=rs.getString("class_name")%>

</td>

<td>

<%=rs.getString("status")%>

</td>

<td>

<%=rs.getString("attendance_date")%>

</td>

<td>

<a href="StudentPDFServlet?id=<%=rs.getInt("id")%>">

<button class="submit-btn">

Generate PDF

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

<br><br>

<a href="ExportCSVServlet">

<button class="submit-btn">

Export CSV

</button>

</a>

</div>

</div>

</body>
</html>