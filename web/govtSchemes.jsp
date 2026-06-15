<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>Government Schemes</title>

<link rel="stylesheet" href="dashboard.css">

</head>

<body>

<div class="main">

<h1>Government Scheme Eligibility</h1>

<div class="attendance-box">

<table>

<tr>

<th>Student</th>
<th>Class</th>
<th>Attendance %</th>
<th>Status</th>
<th>Action</th>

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
"select * from govt_schemes"
);

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>
<%=rs.getString("student_name")%>
</td>

<td>
<%=rs.getString("class_name")%>
</td>

<td>
<%=rs.getInt("attendance_percentage")%>%
</td>

<td>

<%=rs.getString("eligibility_status")%>

</td>

<td>

<a href="UpdateSchemeServlet?id=<%=rs.getInt("id")%>">

<button class="submit-btn">

Update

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