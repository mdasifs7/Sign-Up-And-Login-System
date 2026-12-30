<%@ page import="java.sql.*"%>

			<%

			Connection con = null;

				try
				{
					Class.forName("com.mysql.cj.jdbc.Driver"); 

					con = DriverManager.getConnection(

					"jdbc:mysql://localhost:3306/studentdb",
					"root",
					"Asif@1234");
				}
				catch (Exception e)
				{
					out.println("Error : "+e.getMessage());
				}
				finally
				{
					if(con!=null)
					{
						try
						{
							con.close();
						} catch(SQLException e){
									out.println(e.getMessage());
								}
					
							}
					}
				%>

