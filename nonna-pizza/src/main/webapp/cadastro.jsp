<!DOCTYPE html>
<html lang="pt-BR">
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cadastro - Nonna Pizza</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Playfair+Display:ital@1&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/base.css">
    <link rel="stylesheet" href="css/auth.css">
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
            <img src="${pageContext.request.contextPath}/img/logo.png" alt="Nonna Pizza" width="52" height="52">
            <strong>Nonna Pizza</strong>
            <span>Bem-vindo</span>
        </div>

        <p class="erro-form" id="erro" role="alert" hidden>Este e-mail já está cadastrado.</p>

        <form action="create-cliente" method="post" class="auth-form">
            <div>
                <label for="nome">Nome</label>
                <input type="text" name="nome" id="nome" placeholder="Seu nome" autocomplete="name" required>
            </div>
            <div>
                <label for="email">Email</label>
                <input type="email" name="email" id="email" placeholder="voce@email.com" autocomplete="email" required>
                <span>${requestScope.message}</span>
            </div>
            <div>
                <label for="telefone">Telefone</label>
                <input type="tel" name="telefone" id="telefone" placeholder="(11) 99999-9999" autocomplete="tel" required>
            </div>
            <div>
                <label for="senha">Senha</label>
                <input type="password" name="senha" id="senha" placeholder="Crie uma senha" autocomplete="new-password" minlength="6" required>
            </div>

            <button type="submit" class="btn btn-primario">Cadastrar</button>
        </form>

        <p class="auth-troca">Já tem uma conta? <a href="login.html">Faça login</a></p>
    </section>
</main>

<script>
    if (location.search.includes("erro")) document.getElementById("erro").hidden = false;
</script>
</body>
</html>