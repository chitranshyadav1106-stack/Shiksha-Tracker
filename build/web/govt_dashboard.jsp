<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>Government Dashboard</title>

<link rel="stylesheet" href="dashboard.css">

<style>

body{
margin:0;
font-family:Arial;
background:#f4f6fb;
}

.sidebar{
width:230px;
height:100vh;
background:white;
position:fixed;
padding:30px;
box-shadow:0 0 10px rgba(0,0,0,0.1);
}

.sidebar h2{
color:#ff6b00;
margin-bottom:40px;
}

.sidebar ul{
list-style:none;
padding:0;
}

.sidebar ul li{
padding:15px;
margin-bottom:10px;
border-radius:10px;
}

.sidebar ul li:hover,
.active{
background:#fff1e8;
}

.sidebar ul li a{
text-decoration:none;
color:black;
font-size:20px;
}

.main{
margin-left:290px;
padding:30px;
}

.topbar{
display:flex;
justify-content:space-between;
align-items:center;
}

.logout-btn{
padding:12px 25px;
background:#ff6b00;
color:white;
border:none;
border-radius:10px;
cursor:pointer;
}

.cards{
display:grid;
grid-template-columns:repeat(4,1fr);
gap:20px;
margin-top:30px;
}

.card{
background:white;
padding:25px;
border-radius:20px;
box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

.green{
color:green;
}

.orange{
color:orange;
}

.red{
color:red;
}

.report-box{
background:white;
padding:30px;
margin-top:30px;
border-radius:20px;
box-shadow:0 2px 10px rgba(0,0,0,0.1);
}

table{
width:100%;
border-collapse:collapse;
margin-top:20px;
}

th{
padding:15px;
background:#ff6b00;
color:white;
text-align:left;
}

td{
padding:15px;
border-bottom:1px solid #ddd;
}

.export-btn{
padding:10px 20px;
background:#ff6b00;
color:white;
border:none;
border-radius:10px;
cursor:pointer;
}

</style>

</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar">

<h2>Shiksha Tracker</h2>

<ul>

<li class="active">
<a href="govt_dashboard.jsp">
Dashboard
</a>
</li>

<li>
<a href="reports.jsp">
Attendance Reports
</a>
</li>

<li>
<a href="analytics.jsp">
School Analytics
</a>
</li>

<li>
<a href="govtSchemes.jsp">
Govt Schemes
</a>
</li>

<li>
<a href="settings.jsp">
Settings
</a>
</li>

</ul>

</div>

<!-- MAIN -->

<div class="main">

<div class="topbar">

<div>

<h1>

Welcome Govt Officer ?

</h1>

<p>

School Attendance Monitoring System

</p>

</div>

<a href="index.html">

<button class="logout-btn">

Logout

</button>

</a>

</div>

<!-- CARDS -->

<div class="cards">

<!-- TOTAL SCHOOLS -->

<div class="card">

<h3>Total Schools</h3>

<h1>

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
"select count(*) from schools"
);

ResultSet rs=ps.executeQuery();

if(rs.next()){

out.print(rs.getInt(1));

}

}catch(Exception e){

out.print(e);

}

%>

</h1>

</div>

<!-- TOTAL STUDENTS -->

<div class="card">

<h3>Total Students</h3>

<h1 class="green">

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
"select count(*) from students"
);

ResultSet rs=ps.executeQuery();

if(rs.next()){

out.print(rs.getInt(1));

}

}catch(Exception e){

out.print(e);

}

%>

</h1>

</div>

<!-- AVG ATTENDANCE -->

<div class="card">

<h3>Avg Attendance</h3>

<h1 class="orange">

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

"select round((sum(case when status='Present' then 1 else 0 end)*100/count(*)),2) from attendance"

);

ResultSet rs=ps.executeQuery();

if(rs.next()){

out.print(rs.getDouble(1)+"%");

}

}catch(Exception e){

out.print(e);

}

%>

</h1>

</div>

<!-- ALERTS -->

<div class="card">

<h3>Critical Alerts</h3>

<h1 class="red">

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

"select count(*) from schemes where attendance_percent<75"

);

ResultSet rs=ps.executeQuery();

if(rs.next()){

out.print(rs.getInt(1));

}

}catch(Exception e){

out.print(e);

}

%>

</h1>

</div>

</div>

<!-- REPORTS -->

<div class="report-box">

<h2>Government Reports</h2>

<table>

<tr>

<th>Report Name</th>
<th>Status</th>
<th>Export</th>

</tr>

<tr>

<td>Monthly Attendance Report</td>

<td>

Ready

</td>

<td>

<a href="ExportPDFServlet">

<button class="export-btn">

PDF

</button>

</a>

</td>

</tr>

<tr>

<td>School Performance Report</td>

<td>

Ready

</td>

<td>

<a href="ExportCSVServlet">

<button class="export-btn">

CSV

</button>

</a>

</td>

</tr>

<tr>

<td>Low Attendance Students</td>

<td>

Ready

</td>

<td>

<a href="lowAttendance.jsp">

<button class="export-btn">

View

</button>

</a>

</td>

</tr>

<tr>

<td>Scheme Eligibility Report</td>

<td>

Ready

</td>

<td>

<a href="govtSchemes.jsp">

<button class="export-btn">

Open

</button>

</a>

</td>

</tr>

</table>

</div>

</div>

</body>
</html>