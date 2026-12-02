<%-- 
    Document   : Quiz (formulário de cadastro das respostas)
    Projeto    : ProjPesqQuiz (Tomcat 8.5)
    Função     : Renderiza dinamicamente o formulário com o campo de nome e todas as
                 questões e alternativas definidas em QuizConteudo, enviando via POST
                 para Cadastro.jsp.
--%>

<%-- Diretivas de página: codificação UTF-8 e importação do conteúdo do quiz e utilitário HTML --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="model.QuizConteudo"%>
<%@page import="util.Html"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Quiz – Sistema Solar</title>
        <%-- Folha de estilos compartilhada do projeto --%>
        <link rel="stylesheet" href="css/estilo.css">
    </head>
    <body>
        <%-- Cabeçalho superior e links de navegação entre início, quiz e gerenciamento --%>
        <header class="topo">
            <a class="logo" href="index.html">🪐 Sistema Solar</a>
            <nav>
                <a href="index.html">Início</a>
                <a href="Quiz.jsp">Quiz</a>
                <a href="MenuQuiz.html">Gerenciar</a>
            </nav>
        </header>

        <div class="pagina">
            <div class="caixa">
                <h1>Quiz – Sistema Solar</h1>
                <p style="text-align:center">Informe seu nome e escolha uma alternativa (1 a 4) em cada questão.</p>

                <%-- Formulário POST direcionado a Cadastro.jsp para validação e gravação --%>
                <form method="POST" action="Cadastro.jsp">
                    <%-- Campo obrigatório para o nome do participante (máximo de 100 caracteres) --%>
                    <label class="campo" for="nome">Seu nome:</label>
                    <input type="text" id="nome" name="nome" maxlength="100" required>

                    <%
                        // Laço externo: gera um agrupamento (<fieldset>) para cada questão (1 até TOTAL_QUESTOES)
                        for (int q = 1; q <= QuizConteudo.TOTAL_QUESTOES; q++) {
                    %>
                    <fieldset class="questao">
                        <%-- Enunciado da questão q obtido de QuizConteudo e escapado com Html.escapar --%>
                        <legend><%= q %>. <%= Html.escapar(QuizConteudo.getEnunciado(q)) %></legend>
                        <%
                            // Laço interno: gera os botões de rádio (1 até TOTAL_ALTERNATIVAS) para a questão q
                            for (int a = 1; a <= QuizConteudo.TOTAL_ALTERNATIVAS; a++) {
                        %>
                        <label class="opcao">
                            <%-- O atributo name="r1", "r2"... agrupa as alternativas da questão q --%>
                            <input type="radio" name="r<%= q %>" value="<%= a %>" required>
                            <%= a %>) <%= Html.escapar(QuizConteudo.getAlternativa(q, a)) %>
                        </label>
                        <%
                            }
                        %>
                    </fieldset>
                    <%
                        }
                    %>

                    <%-- Botões de envio do formulário e retorno para a página inicial --%>
                    <div class="acoes">
                        <input class="btn" type="submit" value="ENVIAR RESPOSTAS">
                        <a class="btn btn-claro" href="index.html">Voltar à Página Inicial</a>
                    </div>
                </form>
            </div>
        </div>
    </body>
</html>