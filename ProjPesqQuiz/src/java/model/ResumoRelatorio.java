package model;

/**
 * Classe modelo para o relatório-resumo estatístico do quiz.
 * Armazena o número total de participantes/entrevistados e a matriz de contagem
 * indicando quantas vezes cada alternativa (1 a 4) foi escolhida em cada questão (1 a 8).
 */
public class ResumoRelatorio {

    // Quantidade total de participações consideradas no resumo
    private int totalParticipantes;

    // Matriz bidimensional [questão][alternativa] com as contagens de escolha:
    // linhas: 0 .. TOTAL_QUESTOES - 1 (questões 1 a 8)
    // colunas: 0 .. TOTAL_ALTERNATIVAS - 1 (alternativas 1 a 4)
    private final int[][] contagem =
            new int[QuizConteudo.TOTAL_QUESTOES][QuizConteudo.TOTAL_ALTERNATIVAS];

    /**
     * Retorna o número total de participantes.
     *
     * @return total de participantes
     */
    public int getTotalParticipantes() {
        return totalParticipantes;
    }

    /**
     * Define o número total de participantes.
     *
     * @param totalParticipantes total de participantes registrados
     */
    public void setTotalParticipantes(int totalParticipantes) {
        this.totalParticipantes = totalParticipantes;
    }

    /**
     * Retorna quantas vezes uma alternativa específica foi escolhida em uma questão.
     *
     * @param questao número da questão (1 a 8)
     * @param alternativa número da alternativa (1 a 4)
     * @return quantidade de escolhas registradas para aquela alternativa na questão
     */
    public int getContagem(int questao, int alternativa) {
        // Ajusta de base 1 (1..8 / 1..4) para índice 0-based da matriz
        return contagem[questao - 1][alternativa - 1];
    }

    /**
     * Define ou atualiza a contagem de uma alternativa em uma questão específica.
     *
     * @param questao número da questão (1 a 8)
     * @param alternativa número da alternativa (1 a 4)
     * @param valor nova quantidade registrada
     */
    public void setContagem(int questao, int alternativa, int valor) {
        contagem[questao - 1][alternativa - 1] = valor;
    }

    /**
     * Calcula o percentual (0.0 a 100.0) de participantes que escolheram a alternativa.
     * Trata o caso de zero participantes retornando 0.0 para evitar divisão por zero.
     *
     * @param questao número da questão (1 a 8)
     * @param alternativa número da alternativa (1 a 4)
     * @return percentual de escolha da alternativa (0.0 a 100.0)
     */
    public double getPercentual(int questao, int alternativa) {
        // Proteção contra divisão por zero quando ainda não há participações
        if (totalParticipantes == 0) {
            return 0.0;
        }
        // Usa 100.0 (double) para garantir divisão de ponto flutuante e não truncar em divisão inteira
        return getContagem(questao, alternativa) * 100.0 / totalParticipantes;
    }

}