<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>

<head>

<title>Settings</title>

<link rel="stylesheet" href="dashboard.css">

</head>

<body>

<div class="sidebar">

<h2>Shiksha Tracker</h2>

<ul>

<li onclick="window.location.href='admin_dashboard.jsp'">
Dashboard
</li>

<li onclick="window.location.href='manageTeachers.jsp'">
Manage Teachers
</li>

<li onclick="window.location.href='manageStudents.jsp'">
Manage Students
</li>

<li onclick="window.location.href='reports.jsp'">
Attendance Reports
</li>

<li onclick="window.location.href='sendAlerts.jsp'">
Send Alerts
</li>

<li class="active">
Settings
</li>

</ul>

</div>

<div class="main">

<h1>System Settings ??</h1>

<div class="attendance-box">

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
"select * from settings limit 1"
);

ResultSet rs=ps.executeQuery();

if(rs.next()){

%>

<form action="UpdateSettingsServlet" method="post">

<label>System Name</label>

<input type="text"
name="system_name"
value="<%=rs.getString("system_name")%>">

<br><br>

<label>Admin Email</label>

<input type="email"
name="admin_email"
value="<%=rs.getString("admin_email")%>">

<br><br>

<label>Attendance Limit (%)</label>

<input type="number"
name="attendance_limit"
value="<%=rs.getInt("attendance_limit")%>">

<br><br>

<button class="submit-btn">

Update Settings

</button>

</form>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</div>

</div>

</body>
</html>