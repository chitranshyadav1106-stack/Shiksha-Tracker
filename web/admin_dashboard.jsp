

<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Admin Dashboard</title>

<link rel="stylesheet" href="dashboard.css">

</head>

<body>
    <%

int totalTeachers=0;
int totalStudents=0;
int totalAlerts=0;
int attendanceToday=0;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/attendance_system",
"root",
"chotu@123"
);



// TOTAL TEACHERS

PreparedStatement ps1=
con.prepareStatement(
"select count(*) from teachers"
);

ResultSet rs1=ps1.executeQuery();

if(rs1.next()){

totalTeachers=rs1.getInt(1);

}



// TOTAL STUDENTS

PreparedStatement ps2=
con.prepareStatement(
"select count(*) from students"
);

ResultSet rs2=ps2.executeQuery();

if(rs2.next()){

totalStudents=rs2.getInt(1);

}



// ALERTS BELOW 75%

PreparedStatement ps3=
con.prepareStatement(
"select count(*) from attendance_summary where attendance_percentage < 75"
);

ResultSet rs3=ps3.executeQuery();

if(rs3.next()){

totalAlerts=rs3.getInt(1);

}



// PRESENT TODAY %

PreparedStatement ps4=
con.prepareStatement(
"select count(*) from attendance where status='Present'"
);

ResultSet rs4=ps4.executeQuery();

int present=0;

if(rs4.next()){

present=rs4.getInt(1);

}

if(totalStudents>0){

attendanceToday=
(present*100)/totalStudents;

}

}catch(Exception e){

out.println(e);

}

%>

<!-- SIDEBAR -->

<div class="sidebar">

    <h2>Shiksha Tracker</h2>

    <ul>

<li class="active"
onclick="window.location.href='admin_dashboard.jsp'">

Dashboard

</li>

<li
onclick="window.location.href='manageTeachers.jsp'">

Manage Teachers

</li>

<li
onclick="window.location.href='manageStudents.jsp'">

Manage Students

</li>

<li
onclick="window.location.href='reports.jsp'">

Attendance Reports

</li>

<li
onclick="window.location.href='sendAlerts.jsp'">

Send Alerts

</li>

<li
onclick="window.location.href='settings.jsp'">

Settings

</li>
<li>

<a href="govtSchemes.jsp">

Manage Govt. Schemes

</a>

</li>

</ul>

</div>

<!-- MAIN -->

<div class="main">

    <!-- TOPBAR -->

    <div class="topbar">

        <div>

            <h1>Welcome Admin ?</h1>

            <p>
                Attendance Management Control Panel
            </p>

        </div>

        <button class="teacher-btn">

            Logout

        </button>

    </div>

    <!-- CARDS -->

    <div class="cards">

        <div class="card">

            <h3>Total Teachers</h3>

<h1><%=totalTeachers%></h1>
        </div>

        <div class="card">

            <h3>Total Students</h3>

            <h1 class="green">
<%=totalStudents%>
</h1>

        </div>

        <div class="card">

            <h3>Attendance Today</h3>

            <h1 class="orange">
<%=attendanceToday%>%
</h1>

        </div>

        <div class="card">

            <h3>Alerts Sent</h3>

            <h1 class="red">
<%=totalAlerts%>
</h1>

        </div>

    </div>

    <!-- ADMIN ACTIONS -->

    <div class="attendance-box">

        <h2>Admin Controls</h2>

        <table>

            <tr>

                <th>Module</th>
                <th>Description</th>
                <th>Action</th>

            </tr>

            <tr>

                <td>Manage Teachers</td>

                <td>
                    Add / Remove Teachers
                </td>

                <td>
                    <a href="manageTeachers.jsp">
<button class="submit-btn">Open</button>
</a>

                    
                </td>

            </tr>

            <tr>

                <td>Manage Students</td>

                <td>
                    Add / Edit Students
                </td>

                <td>

<a href="manageStudents.jsp">

<button class="submit-btn">

Add Student

</button>

</a>

</td>

            </tr>

            <tr>

                <td>Generate Reports</td>

                <td>
                    Monthly Attendance Reports
                </td>

                <td>

                   <a href="reports.jsp">

<button class="submit-btn">

Generate

</button>

</a>

                </td>

            </tr>

            <tr>

                <td>Send Alerts</td>

                <td>
                    Attendance Below 75%
                </td>

                <td>

                    <a href="sendAlerts.jsp">

<button class="submit-btn">

Send

</button>

</a>

                </td>

            </tr>

        </table>

    </div>

</div>

</body>
</html>