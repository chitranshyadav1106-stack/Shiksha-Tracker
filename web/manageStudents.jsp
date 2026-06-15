<%@page import="java.sql.*"%>

<!DOCTYPE html>
<html>
<head>

<title>Manage Students</title>

<link rel="stylesheet" href="dashboard.css">

</head>

<body>

<div class="main">

<h1>Manage Students</h1>

<div class="attendance-box">

<!-- ADD STUDENT FORM -->

<form action="AddStudentServlet" method="post">

<input type="text"
name="roll_no"
placeholder="Roll Number"
required>

<input type="text"
name="student_name"
placeholder="Student Name"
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

Add Student

</button>

</form>
<form method="get">

<select name="filterClass">

<option value="">All Classes</option>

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

Filter

</button>

</form>

<br><br>

<br><br>

<table>

<tr>

<th>ID</th>
<th>Roll No</th>
<th>Student Name</th>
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

String filterClass=request.getParameter("filterClass");

PreparedStatement ps;

if(filterClass!=null && !filterClass.equals("")){

ps=con.prepareStatement(
"select * from students where class_name=?"
);

ps.setString(1,filterClass);

}else{

ps=con.prepareStatement(
"select * from students"
);

}

ResultSet rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>
<%=rs.getInt("id")%>
</td>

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

<a href="DeleteStudentServlet?id=<%=rs.getInt("id")%>">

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