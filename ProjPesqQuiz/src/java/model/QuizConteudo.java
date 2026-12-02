package model;

/**
 * Classe centralizadora do conteúdo estático do quiz (enunciados, alternativas e gabarito).
 * Mantém todas as questões e respostas em um único ponto para que formulário (Quiz.jsp),
 * cadastro/correção (Cadastro.jsp), edição (editarquiz.jsp / salvarquiz.jsp) e relatórios
 * (RelatorioUsuarios.jsp e outros) compartilhem a mesma fonte de dados.
 */
public class QuizConteudo {

    // Quantidade total de questões do quiz
    public static final int TOTAL_QUESTOES = 8;

    // Quantidade de alternativas (1 a 4) disponíveis por questão
    public static final int TOTAL_ALTERNATIVAS = 4;

    // Vetor com os enunciados das 8 questões sobre o Sistema Solar (índice 0 = questão 1)
    private static final String[] ENUNCIADOS = {
        "Qual é o planeta mais próximo do Sol?",
        "Qual planeta é conhecido como \"planeta vermelho\"?",
        "Qual é o maior planeta do Sistema Solar?",
        "Qual planeta é mais famoso pelos seus anéis?",
        "Como se chama a galáxia em que o Sistema Solar está localizado?",
        "Qual é o único satélite natural da Terra?",
        "Quanto tempo, aproximadamente, a luz do Sol leva para chegar até a Terra?",
        "Qual é o planeta mais quente do Sistema Solar?"
    };

    // Matriz bidimensional [questão][alternativa] com os textos das 4 opções de cada questão
    private static final String[][] ALTERNATIVAS = {
        {"Vênus", "Mercúrio", "Marte", "Terra"},
        {"Júpiter", "Mercúrio", "Marte", "Netuno"},
        {"Saturno", "Júpiter", "Urano", "Terra"},
        {"Marte", "Vênus", "Saturno", "Mercúrio"},
        {"Andrômeda", "Via Láctea", "Triângulo", "Redemoinho"},
        {"Fobos", "Europa", "Titã", "Lua"},
        {"8 minutos", "8 segundos", "8 horas", "8 dias"},
        {"Mercúrio", "Vênus", "Marte", "Júpiter"}
    };

    /**
     * Vetor com o número da alternativa correta (1 a 4) de cada uma das 8 questões.
     * Ex.: posição 0 = 2 (Mercúrio), posição 1 = 3 (Marte), etc.
     */
    private static final int[] GABARITO = {2, 3, 2, 3, 2, 4, 1, 2};

    /**
     * Retorna o enunciado de uma questão específica.
     *
     * @param questao número da questão (de 1 a 8)
     * @return texto do enunciado correspondente
     */
    public static String getEnunciado(int questao) {
        // Subtrai 1 porque os arrays Java começam no índice 0
        return ENUNCIADOS[questao - 1];
    }

    /**
     * Retorna o texto de uma alternativa específica de uma questão.
     *
     * @param questao número da questão (de 1 a 8)
     * @param alternativa número da alternativa (de 1 a 4)
     * @return texto da alternativa correspondente
     */
    public static String getAlternativa(int questao, int alternativa) {
        return ALTERNATIVAS[questao - 1][alternativa - 1];
    }

    /**
     * Retorna o número (1 a 4) da alternativa correta de uma questão.
     *
     * @param questao número da questão (de 1 a 8)
     * @return alternativa correta conforme o gabarito
     */
    public static int getGabarito(int questao) {
        return GABARITO[questao - 1];
    }

    /**
     * Calcula a quantidade total de respostas corretas de uma participação (QuizBean).
     *
     * @param bean participação contendo o vetor de respostas do usuário
     * @return total de acertos (de 0 até TOTAL_QUESTOES)
     */
    public static int calcularAcertos(QuizBean bean) {
        int[] respostas = bean.getRespostas();
        int acertos = 0;
        for (int i = 0; i < TOTAL_QUESTOES; i++) {
            if (respostas[i] == GABARITO[i]) {
                acertos++;
            }
        }
        return acertos;
    }

}