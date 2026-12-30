<%
	Boolean loggedIn = (Boolean)session.getAttribute("loggedIn");

	if(!Boolean.TRUE.equals(loggedIn))
	{
		response.sendRedirect("logIn.html");
		return;

	}
%>

<html>
	<head>
		<title>Welcome</title>
	</head>
	
		<body background="college.jpg">
		
		<center>
		<table  border="1" bgcolor="#FFFFFF" cellpadding="20" cellspacing="0" width="500">
			<tr>
				<td>
				<font color="Green" size="5">
				<b>
			<h3>Welcome <%=session.getAttribute("studentName")%></h3>
			<br>
			</font>
			<font size="4">
			Roll Number: <%=session.getAttribute("studentRoll")%>
			<br><br>
			Email: <%=session.getAttribute("studentEmail")%>
			</b>
			</font>

			<br><br>

			<a href = 'logOut.jsp'> LogOut </a>
				</td>
			<tr>
		
		</table>

			</center>

		</body>
</html>