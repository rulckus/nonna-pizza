<!DOCTYPE html>
<html lang="pt-BR">
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nonna Pizza - Tradição que aquece, sabor que fica</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&family=Playfair+Display:ital@1&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/base.css">
    <link rel="stylesheet" href="css/cliente.css">
    <link rel="stylesheet" href="css/landing.css">
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/img/logo.png">
</head>
<body class="pagina-cliente landing">

<header class="cabecalho">
    <div class="container">
        <a href="/landing" class="marca">
            <img src="${pageContext.request.contextPath}/img/logo.png" alt="Nonna Pizza" width="36" height="36">
            <span>Nonna<small>PIZZA</small></span>
        </a>
        <nav class="menu-topo" aria-label="Principal">
            <c:choose>
                <c:when test="${not empty sessionScope.loggeduser}">
                    <a href="/cardapio">Cardápio</a>
                    <a href="/historico">Meus pedidos</a>
                    <a href="/enderecos">Minha conta</a>
                    <a href="login.jsp" class="btn btn-primario btn-pilula">Entrar</a>
                </c:when>
                <c:otherwise>
                    <a href="/cardapio">Cardápio</a>
                    <a href="login.jsp" class="btn btn-primario btn-pilula">Entrar</a>
                </c:otherwise>
            </c:choose>
        </nav>
    </div>
</header>

<main>
    <section class="hero">
        <div class="container">
            <p class="hero-selo">Feito com amor desde 1985</p>
            <h1>Nonna Pizza</h1>
            <p>Tradição que aquece, sabor que fica</p>
            <a href="/cardapio" class="btn btn-primario btn-grande btn-pilula">Comece seu pedido</a>
        </div>
    </section>

    <section class="secao secao-bege">
        <div class="container">
            <h2 class="titulo-landing">Como funciona</h2>
            <ol class="passos">
                <li class="passo">
                    <span class="passo-icone">
                        <svg class="icone" viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="8"/><path d="M21 21l-4.35-4.35"/></svg>
                    </span>
                    <small>Passo 1</small>
                    <h3>Escolha</h3>
                    <p>Navegue nosso cardápio e escolha suas pizzas favoritas</p>
                </li>
                <li class="passo">
                    <span class="passo-icone">
                        <svg class="icone" viewBox="0 0 24 24" aria-hidden="true"><circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/><path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/></svg>
                    </span>
                    <small>Passo 2</small>
                    <h3>Carrinho</h3>
                    <p>Adicione itens, personalize e veja o total em tempo real</p>
                </li>
                <li class="passo">
                    <span class="passo-icone">
                        <svg class="icone" viewBox="0 0 24 24" aria-hidden="true"><path d="M1 3h15v13H1z"/><path d="M16 8h4l3 3v5h-7z"/><circle cx="5.5" cy="18.5" r="2.5"/><circle cx="18.5" cy="18.5" r="2.5"/></svg>
                    </span>
                    <small>Passo 3</small>
                    <h3>Entrega</h3>
                    <p>Informe seu endereço e entregamos</p>
                </li>
                <li class="passo">
                    <span class="passo-icone">
                        <svg class="icone" viewBox="0 0 24 24" aria-hidden="true"><circle cx="12" cy="12" r="10"/><path d="M8 14s1.5 2 4 2 4-2 4-2M9 9h.01M15 9h.01"/></svg>
                    </span>
                    <small>Passo 4</small>
                    <h3>Aproveite</h3>
                    <p>Receba sua pizza quente e desfrute o sabor autêntico</p>
                </li>
            </ol>
        </div>
    </section>

    <section class="secao">
        <div class="container">
            <h2 class="titulo-landing">Pizzas mais populares</h2>
            <div class="populares">
                <c:forEach var="pizza" items="${pizzasPopulares}">
                    <article class="pizza-card">
                            <img src="${pageContext.request.contextPath}/img/${pizza.image}" loading="lazy">
                             <h3><c:out value="${pizza.sabor}"/></h3>
                              <p><c:out value="${pizza.descricao}"/></p>
                             <span class="valor"><fmt:formatNumber value="${pizza.valor}" type="currency"/></span>

                  <c:choose>
                  <c:when test="${not empty sessionScope.loggeduser}">
                     <form action="/carrinho" method="post">
                        <input type="hidden" name="acao" value="adicionar">
                        <input type="hidden" name="tipo" value="pizza">
                        <input type="hidden" name="id" value="${pizza.id}">
                        <button type="submit" class="btn btn-primario">+ Pedir</button>
                     </form>
                  </c:when>
                    <c:otherwise>

                    </c:otherwise>
                     </c:choose>
                    </article>
                </c:forEach>
            </div>
            <a href="/cardapio" class="ver-cardapio">Ver cardápio completo →</a>
        </div>
    </section>

    <section class="secao secao-bege">
        <div class="container diferenciais">
            <div>
                <h2>Por que Nonna?</h2>
                <ul>
                    <li>
                        <div>
                            <strong>Receita autêntica</strong>
                            <span>Feita pela avó Maria desde 1985 com ingredientes importados da Itália</span>
                        </div>
                    </li>
                    <li>
                        <div>
                            <strong>Forno a lenha</strong>
                            <span>Aquecido diariamente a 400°C para a perfeição de cada pizza</span>
                        </div>
                    </li>
                    <li>
                        <div>
                            <strong>Entrega rápida</strong>
                            <span>Saindo do forno para sua mesa em até 30 minutos</span>
                        </div>
                    </li>
                    <li>
                        <div>
                            <strong>Ingredientes frescos</strong>
                            <span>Comprados diariamente de fornecedores locais selecionados</span>
                        </div>
                    </li>
                </ul>
            </div>
            <div class="foto-forno" role="img" aria-label="Pizza saindo do forno a lenha"></div>
        </div>
    </section>

    <section class="secao">
        <div class="container">
            <h2 class="titulo-landing">O que nossos clientes dizem</h2>
            <div class="depoimentos">
                <article class="depoimento">
                    <p class="depoimento-nome">Carolina S.</p>
                    <p class="estrelas" role="img" aria-label="5 de 5 estrelas">★★★★★</p>
                    <p>Melhor pizza da cidade! A Margherita é simplesmente perfeita. Entrega rápida e quentinha.</p>
                </article>
                <article class="depoimento">
                    <p class="depoimento-nome">Marcos L.</p>
                    <p class="estrelas" role="img" aria-label="5 de 5 estrelas">★★★★★</p>
                    <p>Nonna Pizza virou meu lugar favorito. Autêntica, deliciosa e o atendimento é top!</p>
                </article>
                <article class="depoimento">
                    <p class="depoimento-nome">Beatriz R.</p>
                    <p class="estrelas" role="img" aria-label="5 de 5 estrelas">★★★★★</p>
                    <p>Pedi 3 vezes essa semana. A qualidade é consistente e o preço justo. Recomendo!</p>
                </article>
            </div>
        </div>
    </section>

    <section class="chamada">
        <div class="container">
            <h2>Pronto para degustar?</h2>
            <p>Faça seu primeiro pedido agora e sinta a diferença da pizza feita com tradição</p>
            <a href="/cardapio" class="btn btn-primario btn-grande btn-pilula">Fazer meu pedido</a>
            <small>Entrega: segunda a domingo, 11h–23h | São Paulo e região</small>
        </div>
    </section>
</main>

<footer class="rodape">
    <div class="container">
        <a href="/landing" class="marca">
            <img src="${pageContext.request.contextPath}/img/logo.png" alt="Nonna Pizza" width="32" height="32">
            Nonna Pizza
        </a>
        <p>&copy; 2026 Nonna Pizza. Todos os direitos reservados.</p>
        <nav aria-label="Rodapé">
            <a href="#">Privacidade</a>
            <a href="#">Termos</a>
            <a href="#">Contato</a>
        </nav>
    </div>
</footer>

</body>
</html>