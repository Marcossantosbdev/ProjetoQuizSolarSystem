package DAO;

import java.sql.*;
import model.QuizBean;
import util.ConectaBD;

/**
 * Classe DAO (Data Access Object) responsável por atualizar uma participação
 * existente na tabela 'participacao' do banco de dados 'quizbd'.
 * Projeto: ProjPesqQuiz (Tomcat 8.5).
 */
public class EditarDAO {

    /**
     * Atualiza o nome e as 8 respostas (r1 a r8) de uma participação no banco,
     * localizando o registro pelo seu identificador (id).
     *
     * @param q objeto {@link QuizBean} contendo id, nome atualizado e respostas r1..r8
     * @return {@code true} se ao menos uma linha foi alterada no banco;
     *         {@code false} se o registro não foi encontrado ou se ocorreu erro SQL/conexão
     */
    public boolean Editar(QuizBean q) {
        // Instrução SQL parametrizada com '?' para evitar SQL Injection
        String sql = "UPDATE participacao SET nome=?,r1=?,r2=?,r3=?,r4=?,r5=?,r6=?,r7=?,r8=? "
                   + "WHERE id=?";

        // try-with-resources garante o fechamento automático de Connection e PreparedStatement
        try (Connection conexao = ConectaBD.conectar();
             PreparedStatement ps = conexao.prepareStatement(sql)) {

            // Preenche os parâmetros da cláusula SET (índices 1 a 9)
            ps.setString(1, q.getNome());
            ps.setInt(2, q.getR1());
            ps.setInt(3, q.getR2());
            ps.setInt(4, q.getR3());
            ps.setInt(5, q.getR4());
            ps.setInt(6, q.getR5());
            ps.setInt(7, q.getR6());
            ps.setInt(8, q.getR7());
            ps.setInt(9, q.getR8());

            // Preenche o critério de busca WHERE id=? (índice 10)
            ps.setInt(10, q.getId());

            // executeUpdate() retorna a quantidade de linhas afetadas; > 0 indica sucesso
            return ps.executeUpdate() > 0;   // false = registro não encontrado
        } catch (Exception e) {
            // Registra a exceção no log/console do servidor e sinaliza falha retornando false
            System.out.println("Erro ao editar: " + e);
            return false;
        }
    }

}