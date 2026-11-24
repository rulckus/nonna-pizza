<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Finalizar pedido - Nonna Pizza</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:ital,wght@0,400;0,500;0,600;0,700;1,400&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="css/base.css">
    <link rel="stylesheet" href="css/cliente.css">
    <link rel="icon" type="image/png" href="${pageContext.request.contextPath}/img/logo.png">
</head>
<body class="pagina-cliente">

<header class="cabecalho">
    <div class="container">
        <a href="/landing" class="marca">
            <img src="${pageContext.request.contextPath}/img/logo.png" alt="Nonna Pizza" width="36" height="36">
            <span>Nonna<small>PIZZA</small></span>
        </a>
        <nav class="menu-topo" aria-label="Principal">
            <a href="/cardapio">Cardápio</a>
            <a href="/historico">Meus Pedidos</a>
            <a href="/enderecos">Minha Conta</a>
            <a href="/carrinho" class="carrinho-link"
               aria-label="Carrinho, ${empty carrinho ? 0 : carrinho.quantidadeTotal} itens">
                 <svg class="icone" viewBox="0 0 24 24" aria-hidden="true"><circle cx="9" cy="21" r="1"/><circle cx="20" cy="21" r="1"/><path d="M1 1h4l2.68 13.39a2 2 0 0 0 2 1.61h9.72a2 2 0 0 0 2-1.61L23 6H6"/></svg>
               <span class="carrinho-qtd">${empty carrinho ? 0 : carrinho.quantidadeTotal}</span>
            </a>
        </nav>
    </div>
</header>

<main>
    <div class="container">
        <h1 class="titulo-pagina">Finalizar pedido</h1>

        <form action="/pedido" method="post" class="duas-colunas duas-colunas--checkout">
            <div>
                <section class="bloco">
                    <h2>Itens do pedido</h2>
                    <div id="itens">
                    <c:forEach var="item" items="${carrinho.itens}">
                       <div class="linha-resumo">
                           <span>${item.quantidade}x <c:out value="${item.nome}"/></span>
                           <span><fmt:formatNumber value="${item.preco}" type="currency"/></span>
                       </div>
                    </c:forEach>
                    </div>
                </section>

                <section class="bloco">
                    <div class="bloco-topo">
                        <h2>Endereço de entrega</h2>
                        <a href="/enderecos">Cadastrar/alterar</a>
                    </div>
                    <select name="endereco" id="endereco" required>
                            <option value="" disabled selected>Selecione um endereço</option>
                        <c:forEach var="e" items="${enderecos}">
                            <option value="${e.id}">
                                <c:out value="${e.rua}, ${e.numero} - ${e.bairro}, ${e.cidade}"/>
                            </option>
                        </c:forEach>
                    </select>
                    <p id="aviso" role="alert"></p>
                </section>

                <section class="bloco">
                    <h2>Forma de pagamento</h2>
                    <label class="opcao-pagamento">
                        <span class="opcao-icone">
                            <svg class="icone" viewBox="0 0 24 24" aria-hidden="true"><rect x="2" y="5" width="20" height="14" rx="2"/><path d="M2 10h20"/></svg>
                        </span>
                        Cartão de crédito/débito
                        <input type="radio" name="pagamento" value="1" checked>
                    </label>
                    <label class="opcao-pagamento">
                        <span class="opcao-icone">
                            <svg class="icone" viewBox="0 0 24 24" aria-hidden="true"><path d="M12 3l9 9-9 9-9-9z"/></svg>
                        </span>
                        Pix
                        <input type="radio" name="pagamento" value="2">
                    </label>
                </section>
            </div>

            <aside class="resumo">
                <h2>Total do Pedido</h2>
                <dl>
                   <c:forEach var="item" items="${carrinho.itens}">
                       <div class="linha-resumo">
                           <span>${item.quantidade}x <c:out value="${item.nome}"/></span>
                           <span><fmt:formatNumber value="${item.subtotal}" type="currency"/></span>
                       </div>
                   </c:forEach>
                </dl>
                <button type="submit" class="btn btn-primario btn-grande">Confirmar pedido</button>
            </aside>
        </form>
    </div>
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
        </nav>
    </div>
</footer>


</body>
</html>