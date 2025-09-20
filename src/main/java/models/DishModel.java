package models;

import java.awt.List;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;



public class DishModel 
{
	
	public Connection con = null;
	public Statement statement = null;
	public ArrayList dishList = new ArrayList();
	public DishModel() throws SQLException
	{
		System.out.println("Connecting...");
		String url = "jdbc:mysql://localhost:3306/DishDb?useSSL=false&serverTimezone=UTC";
        String username = "root";
		String password = "satyamrana";
		
		


		  try {
		        Class.forName("com.mysql.cj.jdbc.Driver"); // ensure driver is loaded
		        con = DriverManager.getConnection(url, username, password);
		        System.out.println("Connected to database successfully!");
		    } catch (ClassNotFoundException e) {
		        e.printStackTrace();
		        throw new SQLException("MySQL Driver not found!");
		    }
		

	}

	public ArrayList getDishes() throws SQLException 
	{
		

        String query = "SELECT * FROM Dishes";
        statement = con.createStatement();
        
        ResultSet rs = statement.executeQuery(query);
        while (rs.next()) 
        {
            int id = rs.getInt("id");
            String name = rs.getString("name");
            String description = rs.getString("description");
            double price = rs.getDouble("price");
            String imageUrl = rs.getString("image_url");
            
            DishSchema dish = new DishSchema(id, name, description, price, imageUrl);
            
            dishList.add(dish);
        }
        return dishList;
		
		
	}

	
}
