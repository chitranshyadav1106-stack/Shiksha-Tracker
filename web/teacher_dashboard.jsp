<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>Teacher Dashboard</title>

<link rel="stylesheet" href="dashboard.css">

<style>

select,
input[type="date"]{
padding:12px;
border-radius:8px;
border:none;
background:#f1f1f1;
margin-right:10px;
}

.status-box{
display:flex;
gap:30px;
align-items:center;
}

.status-box label{
display:flex;
align-items:center;
gap:6px;
font-weight:600;
}

</style>

</head>

<body>

<!-- SIDEBAR -->

<div class="sidebar">

<h2>Shiksha Tracker</h2>

<ul>

<li class="active">
<a href="teacher_dashboard.jsp">
Dashboard
</a>
</li>

<li>
<a href="viewAttendance.jsp">
Attendance
</a>
</li>

<li>
<a href="manageStudents.jsp">
Students
</a>
</li>

<li>
<a href="reports.jsp">
Reports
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

<!-- TOPBAR -->

<div class="topbar">

<div>

<h1>
Welcome Teacher ?
</h1>

<p>
Class Wise Attendance Management System
</p>

</div>

<a href="index.html">

<button class="teacher-btn">
Logout
</button>

</a>

</div>

<!-- CARDS -->

<div class="cards">

<!-- TOTAL STUDENTS -->

<div class="card">

<h3>Total Students</h3>

<%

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
"select count(*) from students"
);

ResultSet rs = ps.executeQuery();

if(rs.next()){

%>

<h1>
<%=rs.getInt(1)%>
</h1>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</div>

<!-- PRESENT -->

<div class="card">

<h3>Present</h3>

<%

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
"select count(*) from attendance where status='Present'"
);

ResultSet rs = ps.executeQuery();

if(rs.next()){

%>

<h1 class="green">
<%=rs.getInt(1)%>
</h1>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</div>

<!-- ABSENT -->

<div class="card">

<h3>Absent</h3>

<%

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
"select count(*) from attendance where status='Absent'"
);

ResultSet rs = ps.executeQuery();

if(rs.next()){

%>

<h1 class="red">
<%=rs.getInt(1)%>
</h1>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</div>

<!-- LEAVE -->

<div class="card">

<h3>Leave</h3>

<%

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
"select count(*) from attendance where status='Leave'"
);

ResultSet rs = ps.executeQuery();

if(rs.next()){

%>

<h1 class="orange">
<%=rs.getInt(1)%>
</h1>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</div>

</div>

<!-- ATTENDANCE SECTION -->

<div class="attendance-box">

<h2>Take Attendance</h2>

<!-- LOAD STUDENTS -->

<form action="teacher_dashboard.jsp" method="get">

<select name="class_name" required>

<option value="">Select Class</option>

<%

for(int i=1;i<=12;i++){

%>

<option>

Class <%=i%>

</option>

<%

}

%>

</select>

<input type="date" name="date" required>

<button class="submit-btn">
Load Students
</button>

</form>

<br><br>

<%

String className = request.getParameter("class_name");

String date = request.getParameter("date");

if(className != null && date != null){

%>

<!-- SAVE ATTENDANCE -->

<form action="SaveAttendance" method="post">

<input type="hidden"
name="date"
value="<%=date%>">

<input type="hidden"
name="class_name"
value="<%=className%>">

<table>

<tr>

<th>Roll No</th>
<th>Student Name</th>
<th>Status</th>

</tr>

<%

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
"select * from students where class_name=?"
);

ps.setString(1,className);

ResultSet rs = ps.executeQuery();

while(rs.next()){

String rollNo = rs.getString("roll_no");

%>

<tr>

<td>

<%=rollNo%>

<input type="hidden"
name="roll_no"
value="<%=rollNo%>">

</td>

<td>

<%=rs.getString("student_name")%>

<input type="hidden"
name="student_name"
value="<%=rs.getString("student_name")%>">

</td>
<td>

<div class="status-box">

<label class="radio-label">

<input type="radio"
name="status_<%=rollNo%>"
value="Present"
checked>

<span>Present</span>

</label>

<label class="radio-label">

<input type="radio"
name="status_<%=rollNo%>"
value="Absent">

<span>Absent</span>

</label>

</div>

</td>
</tr>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</table>

<br>

<button class="submit-btn">
Save Attendance
</button>

<a href="viewAttendance.jsp">
View Attendance
</a>

</form>

<%

}

%>

</div>

</div>

</body>
</html>