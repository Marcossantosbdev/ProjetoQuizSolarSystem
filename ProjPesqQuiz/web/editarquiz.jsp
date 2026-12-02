<%-- 
    Document   : editarquiz (formulário de edição, carrega os dados do banco)
    Projeto    : ProjPesqQuiz (Tomcat 8.5)
    Função     : Lê o parâmetro 'id' recebido via GET da listagem, busca o registro
                 correspondente em ListarDAO.Buscar(id), trata erros/inexistência
                 e renderiza o formulário pré-preenchido que envia para salvarquiz.jsp.
--%>

<%-- Diretivas de página: UTF-8 e importação do DAO, modelo, conteúdo e utilitário HTML --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.ListarDAO"%>
<%@page import="model.QuizBean"%>
<%@page import="model.QuizConteudo"%>
<%@page import="util.Html"%>
<%
    // 1. Carrega o registro escolhido na listagem a partir do ID da query string
    QuizBean quiz = null;
    String erro = null;
    try {
        // Converte o parâmetro 'id' da URL (ex.: editarquiz.jsp?id=3) para inteiro
        int id = Integer.parseInt(request.getParameter("id"));
        ListarDAO dao = new ListarDAO();
        // Busca a participação pelo ID no banco de dados
        quiz = dao.Buscar(id);
        if (quiz == null) {
            erro = "Registro não encontrado.";
        }
    } catch (NumberFormatException e) {
        // Caso o 'id' não seja um número inteiro válido ou esteja ausente
        erro = "Identificador inválido.";
    } catch (Exception e) {
        // Outras falhas (ex.: problema de conexão ou consulta)
        erro = "Erro: " + e.getMessage();
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Editar Participação</title>
        <%-- Folha de estilos compartilhada do projeto --%>
        <link rel="stylesheet" href="css/estilo.css">
    </head>
    <body>
        <%-- Cabeçalho superior e navegação entre as páginas --%>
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
                <h1>Editar Participação</h1>
                <%
                    // Se houve erro ou registro não encontrado, exibe a mensagem tratada
                    if (erro != null) {
                %>
                <div class="msg msg-erro"><%= Html.escapar(erro) %></div>
                <%
                    } else {
                        // Recupera o vetor de respostas já gravadas para pré-marcar os botões de rádio
                        int[] respostas = quiz.getRespostas();
                %>
                <%-- Formulário POST enviado para salvarquiz.jsp para persistir as alterações --%>
                <form method="post" action="salvarquiz.jsp">
                    <%-- Campo oculto preserva o ID da participação para o UPDATE no banco --%>
                    <input type="hidden" name="id" value="<%= quiz.getId() %>">

                    <%-- Campo do nome já preenchido com o valor atual do registro --%>
                    <label class="campo" for="nome">Nome:</label>
                    <input type="text" id="nome" name="nome" maxlength="100" value="<%= Html.escapar(quiz.getNome()) %>" required>

                    <%
                        // Gera todas as questões (1 até TOTAL_QUESTOES) com a alternativa atual marcada (checked)
                        for (int q = 1; q <= QuizConteudo.TOTAL_QUESTOES; q++) {
                    %>
                    <fieldset class="questao">
                        <legend><%= q %>. <%= Html.escapar(QuizConteudo.getEnunciado(q)) %></legend>
                        <%
                            for (int a = 1; a <= QuizConteudo.TOTAL_ALTERNATIVAS; a++) {
                        %>
                        <label class="opcao">
                            <input type="radio" name="r<%= q %>" value="<%= a %>" <%= (respostas[q - 1] == a) ? "checked" : "" %> required>
                            <%= a %>) <%= Html.escapar(QuizConteudo.getAlternativa(q, a)) %>
                        </label>
                        <%
                            }
                        %>
                    </fieldset>
                    <%
                        }
                    %>

                    <%-- Botão para enviar o formulário de atualização ou cancelar voltando à listagem --%>
                    <div class="acoes">
                        <button class="btn" type="submit">SALVAR ALTERAÇÕES</button>
                        <a class="btn btn-claro" href="Listar.jsp">Cancelar</a>
                    </div>
                </form>
                <%
                    }
                %>

                <%-- Botão de retorno à listagem exibido quando ocorre erro no carregamento --%>
                <%
                    if (erro != null) {
                %>
                <div class="acoes"><a class="btn btn-claro" href="Listar.jsp">Voltar à Listagem</a></div>
                <%
                    }
                %>
            </div>
        </div>
    </body>
</html>