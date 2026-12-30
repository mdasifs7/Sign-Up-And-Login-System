<%@ page import="java.sql.*"%>

<html>
	<body background="college.jpg">
		<head>
			<center>
			<h1>Register</h1>
			</center>
		</head>
		
		<center>
		<%
			String name = request.getParameter("name");
			String roll = request.getParameter("roll");
			String email = request.getParameter("email");
			String username = request.getParameter("username");
			String password = request.getParameter("password");

			try
			{
				Class.forName("com.mysql.cj.jdbc.Driver"); 

				Connection con = DriverManager.getConnection(

				"jdbc:mysql://localhost:3306/studentdb",
				"root",
				"Asif@1234"); 

				String sql="INSERT INTO students VALUES(NULL,?,?,?,?,?)";

				PreparedStatement ps = con.prepareStatement(sql);
			
				ps.setString(1,name);
				ps.setString(2,roll);
				ps.setString(3,email);			
				ps.setString(4,username);
				ps.setString(5,password);

				int result = ps.executeUpdate();
				
				if(result>0)
				{
					out.println("<h1><font color='black' face='Arial' >Registration Successfully</h1>");
					out.println("<a href = 'logIn.html'> Login Now </a>");
				}
				
			}
			catch (Exception e)
			{
				out.println("<h2><font color='black' face='Arial' > Error : "+e.getMessage());
			}
		%>
		</center>
	<body>
</html>
