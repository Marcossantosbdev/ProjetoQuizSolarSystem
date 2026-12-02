<%-- 
    Document   : Listar (lista as participações com opções de editar e excluir)
    Projeto    : ProjPesqQuiz (Tomcat 8.5)
    Função     : Página JSP responsável por consultar as participações do quiz via DAO
                 e renderizar uma tabela HTML com as respostas (r1 a r8) e ações de CRUD.
--%>

<%-- Diretivas de página: definem codificação UTF-8 e importam classes Java necessárias --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.ListarDAO"%>
<%@page import="model.QuizBean"%>
<%@page import="java.util.List"%>
<%@page import="util.Html"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Participações Cadastradas</title>
        <%-- Importa a folha de estilos externa da pasta css --%>
        <link rel="stylesheet" href="css/estilo.css">
    </head>
    <body>
        <%-- Cabeçalho superior e barra de navegação entre as telas do sistema --%>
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
                <h1>Listar Participações</h1>

                <%-- Contêiner com rolagem horizontal para acomodar várias colunas em telas menores --%>
                <div class="rolagem">
                <table class="tabela">
                    <thead>
                        <tr>
                            <th>nome</th>
                            <th class="centro">r1</th><th class="centro">r2</th><th class="centro">r3</th><th class="centro">r4</th>
                            <th class="centro">r5</th><th class="centro">r6</th><th class="centro">r7</th><th class="centro">r8</th>
                            <th colspan="2" class="centro">ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            // Bloco Java (scriptlet) executado no servidor (Tomcat 8.5) antes de enviar o HTML
                            try {
                                // Instancia o DAO responsável por buscar os registros no banco de dados
                                ListarDAO dao = new ListarDAO();
                                // Obtém a lista de objetos QuizBean preenchidos com os dados de cada participação
                                List<QuizBean> lista = dao.Listar();

                                // Caso não existam registros, exibe uma linha informativa ocupando as 11 colunas
                                if (lista.isEmpty()) {
                        %>
                        <tr><td colspan="11" class="centro">Nenhuma participação cadastrada.</td></tr>
                        <%
                                }

                                // Percorre cada participação (QuizBean) retornada na lista
                                for (QuizBean p : lista) {
                        %>
                        <tr>
                            <%-- Html.escapar(...) ajuda a evitar XSS escapando caracteres especiais no nome --%>
                            <td><%= Html.escapar(p.getNome()) %></td>

                            <%-- Exibe as 8 respostas (r1 a r8) armazenadas no modelo QuizBean --%>
                            <td class="centro"><%= p.getR1() %></td>
                            <td class="centro"><%= p.getR2() %></td>
                            <td class="centro"><%= p.getR3() %></td>
                            <td class="centro"><%= p.getR4() %></td>
                            <td class="centro"><%= p.getR5() %></td>
                            <td class="centro"><%= p.getR6() %></td>
                            <td class="centro"><%= p.getR7() %></td>
                            <td class="centro"><%= p.getR8() %></td>

                            <%-- Link de edição passando o ID da participação via query string --%>
                            <td><a href="editarquiz.jsp?id=<%= p.getId() %>" class="btn btn-azul btn-pequeno">Editar</a></td>

                            <%-- Link de exclusão com confirmação JavaScript no navegador antes de navegar --%>
                            <td><a href="excluirquiz.jsp?id=<%= p.getId() %>" class="btn btn-vermelho btn-pequeno"
                                   onclick="return confirm('Deseja realmente excluir esta participação?');">Excluir</a></td>
                        </tr>
                        <%
                                }   // fecha o laço for de iteração sobre a lista
                            } catch (Exception e) {
                                // Em caso de falha na consulta/conexão, exibe a mensagem de erro tratada
                        %>
                        <tr><td colspan="11">Erro: <%= Html.escapar(String.valueOf(e.getMessage())) %></td></tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
                </div>

                <%-- Botões de ação na parte inferior para iniciar novo quiz ou voltar ao menu --%>
                <div class="acoes">
                    <a class="btn" href="Quiz.jsp">Nova participação</a>
                    <a class="btn btn-claro" href="MenuQuiz.html">Voltar ao Menu</a>
                </div>
            </div>
        </div>
    </body>
</html>