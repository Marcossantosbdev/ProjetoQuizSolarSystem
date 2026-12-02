<%-- 
    Document   : excluirquiz (exclui a participação escolhida na listagem)
    Projeto    : ProjPesqQuiz (Tomcat 8.5)
    Função     : Lê o parâmetro 'id' recebido da listagem, chama ExcluirDAO.Excluir(id)
                 para remover o registro no banco de dados, trata ID inválido/falha
                 e exibe a mensagem de sucesso ou erro.
--%>

<%-- Diretivas de página: UTF-8 e importação do DAO de exclusão e utilitário HTML --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.ExcluirDAO"%>
<%@page import="util.Html"%>
<%
    // 1. Executa a exclusão do registro correspondente ao 'id' informado
    boolean excluiu = false;
    try {
        // Converte o parâmetro 'id' (ex.: excluirquiz.jsp?id=5) para inteiro
        int id = Integer.parseInt(request.getParameter("id"));
        ExcluirDAO excluir = new ExcluirDAO();
        // Solicita ao DAO a remoção do registro e armazena o resultado booleano
        excluiu = excluir.Excluir(id);
    } catch (NumberFormatException e) {
        // Caso o parâmetro 'id' não seja um número inteiro válido, mantém excluiu como false
        excluiu = false;
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Excluir Registro</title>
        <%-- Folha de estilos compartilhada do projeto --%>
        <link rel="stylesheet" href="css/estilo.css">
    </head>
    <body>
        <%-- Cabeçalho superior e navegação entre as telas --%>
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
                <%
                    // Exibe feedback positivo se o registro foi excluído
                    if (excluiu) {
                %>
                <h1>Registro Excluído</h1>
                <div class="msg msg-ok">Registro excluído com sucesso !!!</div>
                <%
                    // Exibe mensagem de erro caso o ID seja inválido, o registro não exista ou haja falha
                    } else {
                %>
                <h1>Erro na Exclusão</h1>
                <div class="msg msg-erro">Erro na Exclusão / Registro não existe !!!</div>
                <%
                    }
                %>

                <%-- Botões para voltar à listagem ou retornar à página inicial --%>
                <div class="acoes">
                    <a class="btn btn-azul" href="Listar.jsp">Voltar à Listagem</a>
                    <a class="btn btn-claro" href="index.html">Voltar à Página Inicial</a>
                </div>
            </div>
        </div>
    </body>
</html>