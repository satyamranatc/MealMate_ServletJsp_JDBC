<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="models.DishSchema" %>

<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Meal Mate Dish</title>
    <link rel="stylesheet" href="./Dish.css" />
    <link
      rel="icon"
      href="https://cdn-icons-png.flaticon.com/512/9418/9418642.png"
    />
    <style>
      /* Basic CSS Boilerplate */
      * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
      }

      body {
        font-family: Arial, sans-serif;
        background-color: #f9f9f9;
        color: #333;
      }

      nav {
        position: sticky;
        top: 0;
        z-index: 10;
        background-color: white;
        color: black;
        box-shadow: 0px 2px 4px lightgray;
        padding: 0.75rem 1.2rem;
        display: flex;
        align-items: center;
        justify-content: space-between;
      }
      #LogoSection {
        display: flex;
        align-items: center;
        column-gap: 10px;
      }

      #LogoSection img {
        width: 50px;
        height: 50px;
      }

      #SearchBar {
        display: flex;
        align-items: center;
        justify-content: center;
        column-gap: 20px;
        width: 45%;
      }

      #SearchBar input {
        width: 100%;
        padding: 0.5rem 1rem;
        border-radius: 5px;
        border: 1px solid lightgray;
      }

      #SearchBar button {
        padding: 0.5rem 1rem;
        border-radius: 5px;
        border: none;
        background-color: #ff004c;
        color: white;
        cursor: pointer;
        transition: 0.2s;
      }

      #SearchBar button:hover {
        background-color: #d80041;
      }
      #SearchBar button:active {
        transform: scale(0.95);
      }

      @keyframes Drop {
        from {
          opacity: 0;
          transform: translateY(-100px);
        }
        to {
          opacity: 1;
          transform: translateY(0px);
        }
      }
      nav ul {
        list-style: none;
        display: flex;
        align-items: center;
        justify-content: center;
        column-gap: 0.75rem;
      }

      nav ul li {
        animation: Drop var(--t);
      }

      a {
        text-decoration: none;
        color: black;
        transition: 0.2s;
      }

      a:hover {
        color: #ff004c;
        position: relative;
      }
      a::before {
        position: absolute;
        content: "";
        width: 0%;
        height: 2px;
        background-color: #ff004c;
        bottom: 0;
        left: 0;
        transition: 0.2s;
      }
      a:hover::before {
        width: 100%;
      }
      a:active {
        transform: scale(0.95);
      }

      main {
        min-height: 100vh;
        padding: 1rem;
      }
      #DishListHeader {
        margin-bottom: 1rem;
      }

      #DishGrid {
        display: flex;
        align-content: center;
        justify-content: space-between;
        flex-wrap: wrap;
        column-gap: 1rem;
        row-gap: 2rem;
      }

      .DishCard {
        height: 400px;
        min-width: 300px;
        flex: 1;
        background-color: #f9ecf0;
        box-shadow: 0px 1px 2px lightgray;
        border-radius: 16px;
        overflow: hidden;
      }

      .DishCard img {
        height: 60%;
        width: 100%;
        object-fit: cover;
      }

      .DishCard h2 {
        margin-top: 0.2rem;
        margin-left: 0.5rem;
      }

      .DishCard p:first-of-type {
        margin-top: 0.4rem;
        margin-left: 0.5rem;
      }

      .DishCard p:last-of-type {
        color: gray;
        margin-top: 0.75rem;
        margin-left: 0.5rem;
      }

      .DishCard button {
        margin-top: 0.75rem;
        margin-left: 0.5rem;
        padding: 0.5rem 1rem;
        border-radius: 16px;
        border: none;
        background-color: #ff004c;
        color: white;
        cursor: pointer;
        transition: 0.2s;
      }

      .DishCard button:hover {
        background-color: #d80041;
      }
      .DishCard button:active {
        transform: scale(0.95);
      }
    </style>
  </head>
  <body>
    <nav>
      <div id="LogoSection">
        <img
          src="https://cdn-icons-png.flaticon.com/512/9418/9418642.png"
          alt="Meal Mate Logo"
        />
        <h1>Meal Mate</h1>
      </div>
      <div id="SearchBar">
        <input type="text" placeholder="Search..." />
        <button>Search</button>
      </div>
      <ul>
        <li style="--t: 0.2s"><a href="#">Home</a></li>
        <li style="--t: 0.4s"><a href="#">Dishes</a></li>
        <li style="--t: 0.6s"><a href="#">About</a></li>
      </ul>
    </nav>

    <main>
      <h2 id="DishListHeader">Dish List:</h2>
      <div id="DishGrid">
      	<%
            ArrayList<DishSchema> dishes = (ArrayList<DishSchema>) request.getAttribute("dishes");
            if (dishes != null) {
                for (DishSchema d : dishes) {
                  %>
                  <div class="DishCard">
                      <img src="<%= d.getImageUrl() %>" alt="<%= d.getName() %>" width="150">
                      <h2><%= d.getName() %></h2>
                      <p><%= d.getDescription() %></p>
                      <p>₹ <%= d.getPrice() %></p>
                      <button>Buy Now</button>
                      
                  </div>
          <%
                  }
              } 
              
            else 
            {
                %>
                 <p>No dishes found.</p>
                <%
              }
          %>
      </div>
    </main>
  </body>
</html>
