<%@page import="java.sql.*"%>

<html>
<head>

<title>Low Attendance Schools</title>

</head>

<body>

<h1>Low Attendance Students</h1>

<table border="1" cellpadding="10">

<tr>

<th>Student</th>
<th>Attendance %</th>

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

"select * from schemes where attendance_percent<75"

);

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>

<%=rs.getString("student_name")%>

</td>

<td>

<%=rs.getInt("attendance_percent")%>%

</td>

</tr>

<%

}

}catch(Exception e){

out.print(e);

}

%>

</table>

</body>
</html>