<%@ page contentType="text/html; charset=UTF-8" %>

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
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styledashboard.css">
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

<div class="wrapper">

    <section>
        <h2>Bem-vindo</h2>
        <p>
            Olá, <strong>${sessionScope.utilizador.nome}</strong>
        </p>
        <p>
            Este é o painel principal da aplicação.
        </p>
    </section>

    <div class="dashboard-cards">

        <div class="card">
            <h3>Utilizadores</h3>
            <p>Gerir utilizadores do sistema</p>
            <a class="card-link" href="${pageContext.request.contextPath}/utilizadores">Ver lista</a>
        </div>
        <div class="card">
            <h3>Conta</h3>
            <p>Terminar sessão</p>
            <a class="card-link"href="${pageContext.request.contextPath}/logout">Logout</a>
        </div>

    </div>

</div>

<footer>
    <div class="wrapper">
        &copy; 2026 – Projeto JSP
    </div>
</footer>

</body>
</html>
