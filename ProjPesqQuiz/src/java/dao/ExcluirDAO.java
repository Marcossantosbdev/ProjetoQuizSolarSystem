package DAO;

import java.sql.*;
import util.ConectaBD;

/**
 * Classe DAO (Data Access Object) responsável por excluir uma participação
 * da tabela 'participacao' no banco de dados 'quizbd'.
 * Projeto: ProjPesqQuiz (Tomcat 8.5).
 */
public class ExcluirDAO {

    /**
     * Remove do banco de dados o registro correspondente ao identificador informado.
     *
     * @param id identificador único (chave primária) da participação a ser removida
     * @return {@code true} se ao menos uma linha foi excluída;
     *         {@code false} se o registro não existir ou ocorrer erro SQL/conexão
     */
    public boolean Excluir(int id) {
        // Comando SQL DELETE parametrizado com '?' para evitar SQL Injection
        String sql = "DELETE FROM participacao WHERE id=?";

        // try-with-resources encerra automaticamente Connection e PreparedStatement após o uso
        try (Connection conexao = ConectaBD.conectar();
             PreparedStatement ps = conexao.prepareStatement(sql)) {

            // Define o parâmetro '?' com o ID da participação a ser excluída
            ps.setInt(1, id);

            // executeUpdate() retorna o número de linhas afetadas; > 0 indica que o registro existia e foi apagado
            return ps.executeUpdate() > 0;   // false = registro não existe
        } catch (Exception e) {
            // Registra o erro no log/console do servidor e retorna false indicando falha na operação
            System.out.println("Erro ao excluir: " + e);
            return false;
        }
    }

}