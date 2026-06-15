<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Mark Attendance</title>

    <link rel="stylesheet" href="css/style.css">

    <style>

        body{
            font-family: Arial;
            background: linear-gradient(135deg,#4facfe,#8e44ad);
            margin:0;
            padding:40px;
        }

        .container{
            background:white;
            width:80%;
            margin:auto;
            padding:30px;
            border-radius:20px;
        }

        h1{
            text-align:center;
            margin-bottom:30px;
        }

        table{
            width:100%;
            border-collapse:collapse;
        }

        th,td{
            padding:15px;
            border-bottom:1px solid #ddd;
            text-align:center;
        }

        th{
            background:#6c5ce7;
            color:white;
        }

        .btn{
            padding:12px 25px;
            background:#6c5ce7;
            color:white;
            border:none;
            border-radius:10px;
            cursor:pointer;
            margin-top:20px;
        }

    </style>

</head>
<body>

<div class="container">

<h1>Mark Attendance</h1>

<form action="MarkAttendanceServlet" method="post">

<table>

<tr>
    <th>Roll No</th>
    <th>Name</th>
    <th>Present</th>
    <th>Absent</th>
</tr>

<%

try{

    Class.forName("com.mysql.cj.jdbc.Driver");

    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/attendance_system",
        "root",
        "root"
    );

    Statement st = con.createStatement();

    ResultSet rs = st.executeQuery("SELECT * FROM students");

    while(rs.next()){

%>

<tr>

<td><%= rs.getString("roll_no") %></td>

<td><%= rs.getString("student_name") %></td>

<td>
<input type="radio"
name="status_<%= rs.getInt("id") %>"
value="Present">
</td>

<td>
<input type="radio"
name="status_<%= rs.getInt("id") %>"
value="Absent">
</td>

</tr>

<%
    }

}catch(Exception e){
    out.println(e);
}

%>

</table>

<center>
<button type="submit" class="btn">
Save Attendance
</button>
</center>

</form>

</div>

</body>
</html>