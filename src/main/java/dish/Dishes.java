package dish;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import models.DishModel;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;

@WebServlet("/Dishes")
public class Dishes extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
	DishModel dishModel;
    public Dishes() throws SQLException {
        super();
         dishModel = new DishModel();
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{
        try
        {
			ArrayList dishes = dishModel.getDishes();
			request.setAttribute("dishes", dishes);  // pass data to JSP
		} 
        catch (SQLException e) {
			e.printStackTrace();
		}


		request.getRequestDispatcher("Dishes/Dishes.jsp").forward(request, response);

	}

}
