<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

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
<title>Dashboard</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/styleutilizadores.css">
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
				<li><a href="${pageContext.request.contextPath}/dashboard.jsp">Dashboard</a>
				</li>
				<li><a href="${pageContext.request.contextPath}/utilizadores">Utilizadores</a>
				</li>
				<li><a href="${pageContext.request.contextPath}/logout">Logout</a>
				</li>
			</ul>
		</div>
	</nav>

	<div class="wrapper layout">
		<main>
			<section>

				<h2>Clientes</h2>

				<p>
					<a
						href="${pageContext.request.contextPath }/utilizadores/adicionar.jsp"
						class="btn btn-edit">+ Novo Cliente</a>
				</p>

				<table border="1">
					<tr>
						<th>ID</th>
						<th>Nome</th>
						<th>Senha</th>
						<th>Ações</th>
					</tr>

					<c:forEach items="${utilizadores}" var="u">
						<tr>

							<td>${u.id}</td>
							<td>${u.nome}</td>
							<td>${u.senha}</td>
							<td><a class="btn btn-edit"
								href="${pageContext.request.contextPath }/utilizadores/editar?id=${u.id}">Editar</a></td>
							<td><a class="btn btn-edit"
								href="${pageContext.request.contextPath }/utilizadores/apagar?id=${u.id}"
								onclick="return confirm('Tem certeza que deseja apagar este utilizador?');">Apagar</a></td>
						</tr>
					</c:forEach>
				</table>
			</section>
		</main>

		<div class="card">

			<p>Utilizador
			<p>
				<strong>${sessionScope.utilizador.nome}</strong>
			</p>
		</div>

	</div>

	</div>

	<footer>
		<div class="wrapper">&copy; 2026 – Projeto JSP</div>
	</footer>

</body>
</html>
