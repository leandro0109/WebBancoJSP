<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<%

     
 String id = request.getParameter("id");
    if(id == null){
    	response.sendRedirect(request.getContextPath() + ("/utilizadores"));
    	return;
    }
    
%>    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Apagar Clientes</title>
</head>
<body>


<h2>Confirmar Apagar</h2>
<p>Tem a certeza?</p>
<a href="<%= request.getContextPath() %>/utilizadores/apagar?id=<%= id %>">Apagar</a>



</body>
</html>