
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">
 table{
 	text-align:center;
 	box-shadow:0px 0px 10px 1px black;
 	padding:20px;
 	border-radius:10px;
 	cellspacing:20px;
 
 	
 }
  button{
  	 width: 120px;
  	 height: 30px;
  	 border:none;
  	 box-shadow:5px 5px 5px black;
  	 background-color: orange;
  	

  }
  #parent{
  	display:flex;
  	flex-direction:column;
  	justify-content: center;
  	align-items: center;
  }
  form{
     display: flex;
     flex-direction: column;
     justify-content: center;
     align-items: center;
  }
</style>
</head>
<body>
	<div id="parent">
		<h1>Add Movies</h1>
		
			
		<form action="add" method="post">
		<table>
		<tr>
			<td><label>Name:</label></td>
			<td><input type="text" name="name"></td>
		</tr>
		<tr>
			<td> <label>Genre:</label></td>
			<td><input type="text" name="genre"></td>
		</tr>
		<tr>
			<td><label>Rating:</label></td>
			<td><input type="text" name="rating"></td>
		</tr>
		<tr>
			<td><label>ImageLink:</label></td>
			<td><input type="text" name="imageLink"></td>
		</tr>
		</table><br>			
			<button>Add</button>
		</form>
		
		
	</div>
</body>
</html>