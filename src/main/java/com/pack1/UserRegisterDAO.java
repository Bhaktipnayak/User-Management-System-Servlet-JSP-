package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UserRegisterDAO 
{
   public int addData(UserBean u)
   {
	   int rowCount=0;
	   try
	   {
		   Connection con=DBConnect.connect();
		   String s="insert into registration values(?,?,?,?,?,?)";
		   PreparedStatement pstmt=con.prepareStatement(s);
		   
		   pstmt.setString(1, u.getU_name());
		   pstmt.setString(2, u.getU_pwd());
		   pstmt.setString(3, u.getU_fname());
		   pstmt.setString(4, u.getU_lname());
		   pstmt.setString(5, u.getU_mail());
		   pstmt.setString(6, u.getU_phone());
		   
		   rowCount=pstmt.executeUpdate();
	   }
	   catch(Exception e)
	   {
		   e.printStackTrace();
	   }
	   return rowCount;
   }
}