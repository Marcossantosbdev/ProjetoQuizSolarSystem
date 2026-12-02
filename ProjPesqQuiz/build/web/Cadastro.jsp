<%-- 
    Document   : Cadastro (grava as respostas do quiz e mostra o resultado)
    Projeto    : ProjPesqQuiz (Tomcat 8.5)
    Função     : Recebe via POST o nome e as respostas (r1..r8) vindos de Quiz.jsp,
                 valida os dados, instancia e preenche QuizBean, chama InserirDAO.Inserir(...)
                 para gravar no banco (quizbd) e exibe feedback, placar e gabarito.
--%>

<%-- Diretivas de página: UTF-8 e importação das classes de acesso a dados, modelo e utilitários --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.InserirDAO"%>
<%@page import="model.QuizBean"%>
<%@page import="model.QuizConteudo"%>
<%@page import="util.Html"%>
<%
    // 1. Leitura e validação dos parâmetros enviados pelo formulário do quiz
    request.setCharacterEncoding("UTF-8");
    String nome = request.getParameter("nome");
    boolean valido = (nome != null && !nome.trim().isEmpty());

    // 2. Instancia o modelo QuizBean e preenche/valida os campos
    QuizBean quiz = new QuizBean();
    if (valido) {
        nome = nome.trim();
        // Limita o tamanho do nome a 100 caracteres para compatibilidade com a coluna do banco
        if (nome.length() > 100) {
            nome = nome.substring(0, 100);
        }
        quiz.setNome(nome);

        // Percorre todas as questões definidas em QuizConteudo.TOTAL_QUESTOES (1 até o total)
        for (int q = 1; q <= QuizConteudo.TOTAL_QUESTOES; q++) {
            try {
                // Converte o parâmetro r1, r2... para inteiro
                int valor = Integer.parseInt(request.getParameter("r" + q));
                // Verifica se o valor está dentro do intervalo válido de alternativas (1 a TOTAL_ALTERNATIVAS)
                if (valor < 1 || valor > QuizConteudo.TOTAL_ALTERNATIVAS) {
                    valido = false;
                } else {
                    // Armazena a resposta da questão q no objeto QuizBean
                    quiz.setResposta(q, valor);
                }
            } catch (NumberFormatException e) {
                // Se faltar resposta ou não for um número válido, marca a submissão como inválida
                valido = false;
            }
        }
    }

    // 3. Persistência no banco de dados via DAO se os dados passaram na validação
    boolean gravou = false;
    if (valido) {
        InserirDAO dao = new InserirDAO();
        gravou = dao.Inserir(quiz);
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Resultado do Quiz</title>
        <link rel="stylesheet" href="css/estilo.css">
    </head>
    <body>
        <%-- Cabeçalho superior e navegação principal --%>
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
                    // Cenário A: dados incompletos ou fora do padrão esperado
                    if (!valido) {
                %>
                <h1>Quiz incompleto</h1>
                <div class="msg msg-erro">Informe o seu nome e responda todas as questões.</div>
                <div class="acoes"><a class="btn" href="Quiz.jsp">Voltar ao Quiz</a></div>
                <%
                    // Cenário B: dados válidos, mas falha na gravação (ex.: banco quizbd desligado/erro SQL)
                    } else if (!gravou) {
                %>
                <h1>Erro no Cadastro</h1>
                <div class="msg msg-erro">Não foi possível gravar suas respostas. Verifique se o banco de dados (quizbd) está ligado.</div>
                <div class="acoes"><a class="btn" href="Quiz.jsp">Tentar novamente</a></div>
                <%
                    // Cenário C: gravação concluída com sucesso -> calcula placar e exibe tabela comparativa
                    } else {
                        int acertos = QuizConteudo.calcularAcertos(quiz);
                        int[] respostas = quiz.getRespostas();
                %>
                <h1>Obrigado, <%= Html.escapar(quiz.getNome()) %>!</h1>
                <div class="msg msg-ok">Dados inseridos com sucesso!!!</div>
                <p class="placar">Você acertou <strong><%= acertos %></strong> de <%= QuizConteudo.TOTAL_QUESTOES %> questões</p>

                <%-- Tabela comparando cada questão, resposta do usuário, gabarito e resultado --%>
                <div class="rolagem">
                <table class="tabela">
                    <thead>
                        <tr><th>Questão</th><th>Sua resposta</th><th>Resposta correta</th><th class="centro">Resultado</th></tr>
                    </thead>
                    <tbody>
                        <%
                            for (int q = 1; q <= QuizConteudo.TOTAL_QUESTOES; q++) {
                                int minha = respostas[q - 1];
                                int certa = QuizConteudo.getGabarito(q);
                        %>
                        <tr>
                            <td><%= q %>. <%= Html.escapar(QuizConteudo.getEnunciado(q)) %></td>
                            <td><%= minha %>) <%= Html.escapar(QuizConteudo.getAlternativa(q, minha)) %></td>
                            <td><%= certa %>) <%= Html.escapar(QuizConteudo.getAlternativa(q, certa)) %></td>
                            <td class="centro <%= (minha == certa) ? "certo" : "errado" %>"><%= (minha == certa) ? "✔ Acertou" : "✘ Errou" %></td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
                </div>

                <%-- Navegação pós-envio para o relatório resumo ou página inicial --%>
                <div class="acoes">
                    <a class="btn btn-verde" href="RelatorioResumo.jsp">Ver o resumo de todos os participantes</a>
                    <a class="btn btn-claro" href="index.html">Voltar à Página Inicial</a>
                </div>
                <%
                    }
                %>
            </div>
        </div>
    </body>
</html>