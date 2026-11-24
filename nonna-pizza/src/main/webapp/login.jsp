<!DOCTYPE html>
<html lang="pt-BR">
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Entrar - Nonna Pizza</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Playfair+Display:ital@1&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/base.css">
    <link rel="stylesheet" href="css/auth.css">
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/img/logo.png">
</head>
<body>

<main class="auth">
    <section class="auth-visual">
        <blockquote>
            <p>"Cada pizza saída deste forno carrega o amor de gerações."</p>
        </blockquote>
    </section>

    <section class="auth-painel">
        <div class="auth-marca">
            <a href="/landing">
                <img src="img/logo.png" alt="Nonna Pizza" width="52" height="52">
            </a>
            <strong>Nonna Pizza</strong>
            <span>Que bom te ver de novo</span>
        </div>


        <form action="login" method="post" class="auth-form">
            <div>
                <label for="email">Email</label>
                <input type="email" name="email" id="email" placeholder="voce@email.com" autocomplete="email" required>
            </div>
            <div>
                <label for="senha">Senha</label>
                <input type="password" name="senha" id="senha" placeholder="Sua senha" autocomplete="current-password" required>
            </div>
            <span>${requestScope.message}</span>
            <button type="submit" class="btn btn-primario">Entrar</button>
        </form>

        <p class="auth-troca">Ainda não tem conta? <a href="cadastro.jsp">Cadastre-se</a></p>
    </section>
</main>

</body>
</html>