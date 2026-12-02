package DAO;

import java.sql.*;
import model.QuizBean;
import util.ConectaBD;

/**
 * Classe DAO (Data Access Object) responsável por inserir uma nova participação
 * na tabela 'participacao' do banco de dados 'quizbd'.
 * Projeto: ProjPesqQuiz (Tomcat 8.5).
 */
public class InserirDAO {

    /**
     * Insere um novo registro de participação com o nome e as 8 respostas (r1 a r8)
     * no banco de dados.
     *
     * @param q objeto {@link QuizBean} contendo nome e respostas r1..r8 preenchidos
     * @return {@code true} se a inserção foi executada sem lançar exceção;
     *         {@code false} caso ocorra erro SQL ou de conexão
     */
    public boolean Inserir(QuizBean q) {
        // Instrução SQL INSERT parametrizada com '?' para evitar SQL Injection
        String sql = "INSERT INTO participacao (nome,r1,r2,r3,r4,r5,r6,r7,r8) "
                   + "VALUES (?,?,?,?,?,?,?,?,?)";

        // try-with-resources encerra automaticamente Connection e PreparedStatement após o uso
        try (Connection conexao = ConectaBD.conectar();
             PreparedStatement ps = conexao.prepareStatement(sql)) {

            // Preenche os parâmetros '?' (índices 1 a 9) a partir dos dados do QuizBean
            ps.setString(1, q.getNome());
            ps.setInt(2, q.getR1());
            ps.setInt(3, q.getR2());
            ps.setInt(4, q.getR3());
            ps.setInt(5, q.getR4());
            ps.setInt(6, q.getR5());
            ps.setInt(7, q.getR6());
            ps.setInt(8, q.getR7());
            ps.setInt(9, q.getR8());

            // Executa o comando de inserção no banco de dados
            ps.executeUpdate();
            return true;
        } catch (Exception e) {
            // Registra a exceção no log/console do servidor e indica falha retornando false
            System.out.println("Erro ao inserir: " + e);
            return false;
        }
    }

}