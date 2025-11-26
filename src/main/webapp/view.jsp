
<!DOCTYPE html>
<%@page import="org.springframework.web.bind.annotation.RequestAttribute"%>
<%@page import="org.springframework.web.bind.annotation.GetMapping"%>
<%@page import="moviecrud.entity.Movie"%>
<%@page import="java.util.List"%>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
<style type="text/css">
table{
	text-align: center;
}
*{
            padding: 0;
            margin: 0;
        }
      
        #parent{
            width: 250px;
            height: 400px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            box-shadow: 0px 0px 20px 1px lightgray;
            border-top-left-radius: 20px;
            border-top-right-radius: 20px; 
            row-gap:7px;
            

        }
        #img-section{
            width: 100%;
            height: 350px;
            background-color: black;
            color: white;
            border-radius: 10px;    
        }
        #img{
            width: 100%;
            height: 280px;   
        }
        img{
            width: 100%;
            height: 100%;
            border-top-left-radius: 20px;
            border-top-right-radius: 20px;  
        }
        #rating{
            width: 100%;
            height: 30px;
            display: flex;
            align-items: center;
            column-gap: 5px;
        }
        #button{
            display: flex;
            justify-content: space-around;
            margin-bottom: 10px;
        }
        button{
            width: 80px;
            height: 30px;
            padding: 5px 10px;
            border: none;
        }
        #btn1{
            background-color: #e11305;
            color: white;
            font-weight: bolder;
        }
         #btn2{
            background-color: green;
            color: white;
            font-weight: bolder;
        }
        #name{
            font-size: 20px;
            font-weight: bolder;
        }
        #genre{
            color: gray;
        }
       #grid{
            width: 95%;
            height: 100%; 
            display: grid;
            grid-template-columns: auto auto auto auto ;
            justify-content: space-between;
            row-gap:30px;
            color:white;
            

        }
        body{
            display: flex;
            flex-direction:column;
            align-items: center;
            row-gap:40px;
            background-color: black;
            color:white;
                }
</style>
</head>
<body>
	<%-- <div align="center">
		<table border="1">
			<tr>
				<th>Name</th>
				<th>Genre</th>
				<th>Ratings</th>
				<th>Image</th>
				<th>Action</th>
			</tr>
			 <%
			   List<Movie> movies =(List<Movie>)request.getAttribute("movies");
			   for(Movie movie : movies) {
			 %>
			<tr>
				<td><%= movie.getName()%></td>
				<td><%= movie.getGenre() %></td>
				<td><%= movie.getRating() %></td>
				<td><img alt="" src="<%= movie.getImageLink() %>" height="100px" width="100px"> </td>
				<td>
				<a href="delete?id=<%=movie.getId() %>"><button>Delete</button></a> 
				<a href="edit?id=<%=movie.getId() %>"><button>Edit</button></a>
				 </td>
			</tr>
			<%
			   }
			%>
		</table>

		</div> --%>
		<div>
		<h1>MOVIES</h1>
		<hr>
		</div>
		
		<div id=grid>
		 <%
			   List<Movie> movies =(List<Movie>)request.getAttribute("movies");
			   for(Movie movie : movies) {
			 %>
		
		
		 <div id="parent">
        <div id="img-section">
            <div id="img">
                <img src="<%= movie.getImageLink() %>" alt="">
            </div>
            <div id="rating"><i class="fa-solid fa-star" style="color: #e11305;"></i><p><%= movie.getRating() %></p></div>
        </div>
        <div>
            <p id="name"><%= movie.getName()%></p>
            <p id="genre"><%= movie.getGenre() %></p>
        </div>
        <div id="button">
           <a href="delete?id=<%=movie.getId() %>"><button id="btn1">Delete</button></a> 
				<a href="edit?id=<%=movie.getId() %>"><button id="btn2">Edit</button></a>
        </div>
    </div>
    
    <%
			   }
			%>
		
		</div>
	 <script type="text/javascript">
	 
 <% if(request.getAttribute("message") != null) { %>
 
		 alert("${message}");
		 
 <% } %>
 
 </script>
	
</body>
</html>