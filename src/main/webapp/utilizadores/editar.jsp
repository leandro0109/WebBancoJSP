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
<title>Editar Clientes</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/editstyle.css">
</head>
<body>
	<form method="post" action="${pageContext.request.contextPath }/utilizadores/editar">
	<input type="hidden" name="id" value="${utilizador.id}" required>
	<p>
	<label>Nome</label>
	<br>
	<input type="text" name="nome" value="${utilizador.nome }" required>
	<p>
	<label>Senha (Opcional)</label>
	<br>
	<input type="text" name="senha"><small>Deixe em branco para manter a senha atual</small>
	<p>
	<label>Nivel de Acesso</label>
	<br>
	<select name="nivel" required>
	<option value="Admin" ${utilizador.nivel=="admin" }>Admin</option>
	<option value="User" ${utilizador.nivel=="user" }>User</option>
	</select>
	<br>
	
	<button type="submit">Guardar Alterações</button>
	</form>
	
</body>
</html>