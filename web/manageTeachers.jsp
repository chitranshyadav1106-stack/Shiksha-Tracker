<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>Manage Teachers</title>

<link rel="stylesheet" href="dashboard.css">

</head>

<body>

<div class="main">

<h1>Manage Teachers</h1>

<div class="attendance-box">

<!-- ADD TEACHER FORM -->

<form action="AddTeacherServlet" method="post">

<input type="text"
name="teacher_name"
placeholder="Teacher Name"
required>

<input type="text"
name="subject_name"
placeholder="Subject"
required>

<select name="class_name">

<option>Class 1</option>
<option>Class 2</option>
<option>Class 3</option>
<option>Class 4</option>
<option>Class 5</option>
<option>Class 6</option>
<option>Class 7</option>
<option>Class 8</option>
<option>Class 9</option>
<option>Class 10</option>
<option>Class 11</option>
<option>Class 12</option>

</select>

<button class="submit-btn">

Add Teacher

</button>

</form>

<br><br>

<table>

<tr>

<th>ID</th>
<th>Teacher Name</th>
<th>Subject</th>
<th>Class</th>
<th>Delete</th>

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
"select * from teachers"
);

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>
<%=rs.getInt("id")%>
</td>

<td>
<%=rs.getString("teacher_name")%>
</td>

<td>
<%=rs.getString("subject_name")%>
</td>

<td>
<%=rs.getString("class_name")%>
</td>

<td>

<a href="DeleteTeacherServlet?id=<%=rs.getInt("id")%>">

<button class="submit-btn">

Delete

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