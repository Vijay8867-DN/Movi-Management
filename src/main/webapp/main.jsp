<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Movie Management</title>
<style type="text/css">
	*{
		margin:0;
		padding:0;
	}
	body{
		display: flex;
		justify-content: center;
		
	
	}
  #child{
     width:90%;
     height:90%;
     background-color: pink;
     display: flex;
     flex-direction: column;
     justify-content:center;
     align-items: center;
     row-gap:20px;
     background-image:linear-gradient(rgba(0,0,0,0.7) ,rgba(256,256,256,0.7)),   url("https://plus.unsplash.com/premium_photo-1710500925162-93486c5a7abe?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OXx8bW92aWUlMjBiYWNrZ3JvdW5kfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=600");
     background-repeat: no-repeat;
     background-size: 100% 100%;
     
  }
  
  button{
  	 width: 120px;
  	 height: 30px;
  	 border:none;
  	 box-shadow:5px 5px 5px black;
  }
  #parent{
  width:100vw;
  height:100vh;
  background-color: lightyellow;
  background-image: url("https://plus.unsplash.com/premium_photo-1710500925162-93486c5a7abe?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OXx8bW92aWUlMjBiYWNrZ3JvdW5kfGVufDB8fDB8fHww&auto=format&fit=crop&q=60&w=600");
    display: flex;
    justify-content: center;
    align-items: center;
  }
  h1{
  font-size:50px;
  color:white;
  font-weight: bold;
  }
</style>
</head>
<body>
<div id="parent">
 <div id="child">
 	<h1>Movie Management</h1>
 	<a href="add"><button>Add Movies</button></a> 
 	<a href="view"><button>Manage</button></a>
 </div>
 </div>
 <script type="text/javascript">
 <% if(request.getAttribute("message") != null) { %>
 alert("${message}");
 <% } %>
 </script>
</body>
</html>