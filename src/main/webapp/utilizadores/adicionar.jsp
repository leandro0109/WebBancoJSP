<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%
	response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
	response.setHeader("Pragma", "no-cache");
	response.setDateHeader("Expires", 0);
	
	if (session == null || session.getAttribute("utilizador") == null) {
		response.sendRedirect(request.getContextPath() + "/index.jsp");
		return;
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Adicionar Clientes</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<header>
    <div class="wrapper">
        <h1>Dashboard</h1>
    </div>
</header>

<nav>
    <div class="wrapper">
        <ul>
            <li>
                <a href="${pageContext.request.contextPath}/dashboard.jsp">Dashboard</a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/utilizadores">Utilizadores</a>
            </li>
            <li>
                <a href="${pageContext.request.contextPath}/logout">Logout</a>
            </li>
        </ul>
    </div>
</nav>

<div class="wrapper layout">

<form method="post" action="<%= request.getContextPath()%>/utilizadores/criar">
	<label>Nome</label>
	<br>
	<input type ="text" name = "nome" required>
	<p>
	<label>Senha</label>
	<br>
	<input type ="password" name = "senha" required>
	<p>
	<label>Nivel Acesso</label>
	<br>
	<select name = "nivel" required>
	<option value = "user">User</option>
	<option value = "admin">Admin</option>
	</select>
	<p>
	
	<button type = "submit">Inserir</button>
	</form>
	
</div>
	
	<div class="card">

        <p>
            Utilizador<p><strong>${sessionScope.utilizador.nome}</strong>
        </p>
        </div>

</body>
</html>