<%-- 
    Document   : salvarquiz (grava a edição feita em editarquiz.jsp)
    Projeto    : ProjPesqQuiz (Tomcat 8.5)
    Função     : Recebe via POST o 'id', o 'nome' e as respostas (r1..r8) vindos de
                 editarquiz.jsp, valida todos os campos, preenche QuizBean, chama
                 EditarDAO.Editar(quiz) para atualizar no banco e exibe o resultado.
--%>

<%-- Diretivas de página: UTF-8 e importação do DAO de edição, modelo, conteúdo e utilitário HTML --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="DAO.EditarDAO"%>
<%@page import="model.QuizBean"%>
<%@page import="model.QuizConteudo"%>
<%@page import="util.Html"%>
<%
    // 1. Configura codificação UTF-8 e prepara o objeto QuizBean e o indicador de validade
    request.setCharacterEncoding("UTF-8");
    QuizBean quiz = new QuizBean();
    boolean valido = true;
    String nome = request.getParameter("nome");

    try {
        // Lê e converte o identificador do registro a ser atualizado
        quiz.setId(Integer.parseInt(request.getParameter("id")));

        // Valida o nome: não pode ser nulo nem vazio após remover espaços
        if (nome == null || nome.trim().isEmpty()) {
            valido = false;
        } else {
            nome = nome.trim();
            // Limita o nome a 100 caracteres para manter consistência com o banco
            if (nome.length() > 100) {
                nome = nome.substring(0, 100);
            }
            quiz.setNome(nome);
        }

        // Valida e atribui cada resposta (r1 até TOTAL_QUESTOES) no intervalo 1..TOTAL_ALTERNATIVAS
        for (int q = 1; q <= QuizConteudo.TOTAL_QUESTOES; q++) {
            int valor = Integer.parseInt(request.getParameter("r" + q));
            if (valor < 1 || valor > QuizConteudo.TOTAL_ALTERNATIVAS) {
                valido = false;
            } else {
                quiz.setResposta(q, valor);
            }
        }
    } catch (NumberFormatException e) {
        // Se 'id' ou alguma resposta 'r<q>' não for um inteiro válido ou faltar, marca como inválido
        valido = false;
    }

    // 2. Se os dados estiverem válidos, executa a atualização no banco via EditarDAO
    boolean alterou = false;
    if (valido) {
        EditarDAO edit = new EditarDAO();
        alterou = edit.Editar(quiz);
    }
%>
<!DOCTYPE html>
<html lang="pt-BR">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Salvar Alterações</title>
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
                    // Cenário A: algum campo obrigatório está inválido/incompleto
                    if (!valido) {
                %>
                <h1>Dados inválidos</h1>
                <div class="msg msg-erro">Informe o nome e escolha uma alternativa em todas as questões.</div>
                <%
                    // Cenário B: dados válidos e atualização concluída no banco
                    } else if (alterou) {
                %>
                <h1>Alteração Efetuada</h1>
                <div class="msg msg-ok">Participação de <strong><%= Html.escapar(quiz.getNome()) %></strong> atualizada com sucesso!!!</div>
                <%
                    // Cenário C: dados válidos, mas registro não encontrado ou falha na gravação
                    } else {
                %>
                <h1>Registro não alterado</h1>
                <div class="msg msg-erro">Registro não encontrado ou erro ao gravar no banco de dados.</div>
                <%
                    }
                %>

                <%-- Botões para voltar à listagem ou retornar ao menu de gerenciamento --%>
                <div class="acoes">
                    <a class="btn btn-azul" href="Listar.jsp">Voltar à Listagem</a>
                    <a class="btn btn-claro" href="MenuQuiz.html">Menu</a>
                </div>
            </div>
        </div>
    </body>
</html>