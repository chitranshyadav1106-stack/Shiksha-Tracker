<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>Attendance Records</title>

<style>

body{
margin:0;
font-family:Arial;
background:#f4f6fb;
}

.main{
padding:40px;
}

h1{
font-size:50px;
margin-bottom:30px;
}

.table-box{
background:white;
padding:30px;
border-radius:20px;
box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

table{
width:100%;
border-collapse:collapse;
}

th{
background:#ff6b00;
color:white;
padding:15px;
text-align:left;
}

td{
padding:15px;
border-bottom:1px solid #ddd;
}

.present{
color:green;
font-weight:bold;
}

.absent{
color:red;
font-weight:bold;
}

.leave{
color:orange;
font-weight:bold;
}

.back-btn{
padding:12px 20px;
background:#ff6b00;
color:white;
border:none;
border-radius:10px;
text-decoration:none;
display:inline-block;
margin-top:20px;
}

</style>

</head>

<body>

<div class="main">

<h1>Attendance Records</h1>

<div class="table-box">

<table>

<tr>

<th>Roll No</th>
<th>Student Name</th>
<th>Class</th>
<th>Date</th>
<th>Status</th>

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
"select * from attendance order by id desc"
);

ResultSet rs=ps.executeQuery();

while(rs.next()){

String status=rs.getString("status");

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
<%=rs.getString("attendance_date")%>
</td>

<td>

<%

if(status.equals("Present")){

%>

<span class="present">

Present

</span>

<%

}else if(status.equals("Absent")){

%>

<span class="absent">

Absent

</span>

<%

}else{

%>

<span class="leave">

Leave

</span>

<%

}

%>

</td>

</tr>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</table>

<a href="teacher_dashboard.jsp"
class="back-btn">

? Back Dashboard

</a>

</div>

</div>

</body>
</html>