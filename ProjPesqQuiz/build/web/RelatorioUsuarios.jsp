<%-- 
    Document   : RelatorioUsuarios (relatório 1: cada usuário e suas respostas)
    Projeto    : ProjPesqQuiz (Tomcat 8.5)
    Função     : Consulta as participações cadastradas via ListarDAO.Listar() e exibe
                 uma tabela com o nome de cada usuário, a alternativa escolhida em cada
                 questão (Q1..Q8), destaque visual verde/vermelho conforme o gabarito de
                 QuizConteudo e o total de acertos.
--%>

<%-- Diretivas de página: UTF-8 e importação do DAO, modelo, conteúdo/gabarito, utilitário e List --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.ListarDAO"%>
<%@page import="model.QuizBean"%>
<%@page import="model.QuizConteudo"%>
<%@page import="util.Html"%>
<%@page import="java.util.List"%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Relatório 1 – Usuários e Respostas</title>
        <%-- Folha de estilos externa da pasta css --%>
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
                <h1>Relatório 1 – Usuários e suas respostas</h1>
                <p style="text-align:center">Os números indicam a alternativa escolhida em cada questão.
                   Em <span class="certo">verde</span> as respostas corretas e em <span class="errado">vermelho</span> as incorretas.</p>

                <div class="rolagem">
                <table class="tabela">
                    <thead>
                        <tr>
                            <th>Usuário</th>
                            <%
                                // Gera dinamicamente os cabeçalhos Q1, Q2... até QuizConteudo.TOTAL_QUESTOES
                                for (int q = 1; q <= QuizConteudo.TOTAL_QUESTOES; q++) {
                            %>
                            <th class="centro">Q<%= q %></th>
                            <%
                                }
                            %>
                            <th class="centro">Acertos</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            try {
                                // Busca todas as participações no banco de dados via DAO
                                ListarDAO dao = new ListarDAO();
                                List<QuizBean> lista = dao.Listar();

                                // Se não houver registros, exibe mensagem ocupando as 10 colunas (Usuário + 8 questões + Acertos)
                                if (lista.isEmpty()) {
                        %>
                        <tr><td colspan="10" class="centro">Nenhuma participação cadastrada.</td></tr>
                        <%
                                }

                                // Percorre cada participação (QuizBean) para montar uma linha do relatório
                                for (QuizBean p : lista) {
                                    // Obtém o vetor com as respostas do usuário (índices 0 a TOTAL_QUESTOES - 1)
                                    int[] respostas = p.getRespostas();
                        %>
                        <tr>
                            <%-- Nome do usuário protegido contra caracteres/HTML maliciosos --%>
                            <td><%= Html.escapar(p.getNome()) %></td>
                            <%
                                    // Compara cada resposta do usuário com o gabarito oficial da questão q
                                    for (int q = 1; q <= QuizConteudo.TOTAL_QUESTOES; q++) {
                                        boolean certa = (respostas[q - 1] == QuizConteudo.getGabarito(q));
                            %>
                            <%-- Aplica classe CSS 'certo' ou 'errado' e exibe o número da alternativa escolhida --%>
                            <td class="centro <%= certa ? "certo" : "errado" %>"><%= respostas[q - 1] %></td>
                            <%
                                    }
                            %>
                            <%-- Calcula e exibe o total de acertos do participante (ex.: 6/8) --%>
                            <td class="centro"><strong><%= QuizConteudo.calcularAcertos(p) %>/<%= QuizConteudo.TOTAL_QUESTOES %></strong></td>
                        </tr>
                        <%
                                }
                            } catch (Exception e) {
                                // Exibe eventual falha ao consultar os dados de forma escapada
                        %>
                        <tr><td colspan="10">Erro: <%= Html.escapar(String.valueOf(e.getMessage())) %></td></tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
                </div>

                <%-- Atalhos para avançar ao Relatório 2 ou voltar ao menu de gerenciamento --%>
                <div class="acoes">
                    <a class="btn btn-verde" href="RelatorioResumo.jsp">Ir para o Relatório 2 (Resumo)</a>
                    <a class="btn btn-claro" href="MenuQuiz.html">Voltar ao Menu</a>
                </div>
            </div>
        </div>
    </body>
</html>