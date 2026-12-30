<%@ page import="java.sql.*"%>

<html>
	<body background="college.jpg">
		<center>
		<%

			String username = request.getParameter("username");
			String password = request.getParameter("password");

			try
			{
				Class.forName("com.mysql.cj.jdbc.Driver"); 

				Connection con = DriverManager.getConnection(

				"jdbc:mysql://localhost:3306/studentdb",
				"root",
				"Asif@1234"); 

				String sql="SELECT * FROM students WHERE username=? AND password=?";

				PreparedStatement ps = con.prepareStatement(sql);
					
				ps.setString(1,username);
				ps.setString(2,password);

				ResultSet rs = ps.executeQuery();
				
				if(rs.next())
				{
					session.setAttribute("loggedIn", true);
					session.setAttribute("studentName", rs.getString("name"));
					session.setAttribute("studentRoll", rs.getString("roll"));
					session.setAttribute("studentEmail", rs.getString("email"));

					response.sendRedirect("welcome.jsp");
				}
				else
				{
					out.println("<h1><font color='black' face='Arial' >Invalid Username or Password</h1>");
					out.println("<a href = 'logIn.html'>Try Again</a>");
				}
				
				rs.close();
				ps.close();
				con.close();
			}
			catch (Exception e)
			{
				out.println("Error : "+e.getMessage());
			}
			
		
		%>
		
		</center>
	</body>
</html>