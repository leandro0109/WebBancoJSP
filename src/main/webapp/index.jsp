<%@ page contentType="text/html; charset=UTF-8" %>

<%
    response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>

<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">
</head>
<body>

<header>
    <div class="wrapper">
        <h1>Empresa XYZ</h1>
        <p>Soluções profissionais para o seu negócio</p>
    </div>
</header>

<%
    String erro = (String) request.getAttribute("erro");
    if (erro != null) {
%>
    <div class="error"><%= erro %></div>
<%
    }
%>

<div class="wrapper layout">

    <main>
        <section>
            <h2>Bem-vindo</h2>
<form method="post"
      action="<%= request.getContextPath() %>/login">
    <label>Utilizador</label><br>
    <input type="text" name="nome" required><br><br>
    <label>Senha</label><br>
    <input type="text" name="senha" required><br><br>
    <button type="submit">Entrar</button>
</form>
        </section>

        <section>
            <h2>Os nossos serviços</h2>
            <p>Oferecemos consultoria e suporte técnico.</p>
        </section>
    </main>

    <aside>
        <h3>Área reservada</h3>
        <p><a href="<%= request.getContextPath() %>/login">Entrar</a></p>
    </aside>

</div>

<footer>
    <div class="wrapper">
        <p>© 2026 Empresa XYZ</p>
    </div>
</footer>

</body>
</html>
