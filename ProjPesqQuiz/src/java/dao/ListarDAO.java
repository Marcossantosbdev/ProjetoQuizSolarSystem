package DAO;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.QuizBean;
import util.ConectaBD;

/**
 * Classe DAO (Data Access Object) responsável por consultar registros da tabela
 * 'participacao' no banco de dados 'quizbd', seja para listar todos os participantes
 * ou para buscar um registro específico pelo seu identificador (id).
 * Projeto: ProjPesqQuiz (Tomcat 8.5).
 */
public class ListarDAO {

    /**
     * Lista todas as participações cadastradas, ordenadas por id.
     * Utilizada na tela de gerenciamento/listagem (Listar.jsp) e no Relatório 1 (RelatorioUsuarios.jsp).
     *
     * @return lista de objetos {@link QuizBean} (pode estar vazia se não houver registros)
     * @throws ClassNotFoundException se o driver JDBC do MySQL não for encontrado
     * @throws SQLException se ocorrer falha na consulta ou conexão com o banco
     */
    public List<QuizBean> Listar() throws ClassNotFoundException, SQLException {
        List<QuizBean> lista = new ArrayList<>();
        String sql = "SELECT * FROM participacao ORDER BY id";

        // try-with-resources encerra Connection, PreparedStatement e ResultSet automaticamente
        try (Connection conexao = ConectaBD.conectar();
             PreparedStatement ps = conexao.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            // Percorre cada linha retornada pelo banco, converte em QuizBean e adiciona à lista
            while (rs.next()) {
                lista.add(montar(rs));
            }
        }
        return lista;
    }

    /**
     * Busca uma única participação pelo seu identificador (id).
     * Utilizada no carregamento do formulário de edição (editarquiz.jsp).
     *
     * @param id identificador único da participação
     * @return instância de {@link QuizBean} encontrada, ou {@code null} se não existir registro com o id
     * @throws ClassNotFoundException se o driver JDBC do MySQL não for encontrado
     * @throws SQLException se ocorrer falha na consulta ou conexão com o banco
     */
    public QuizBean Buscar(int id) throws ClassNotFoundException, SQLException {
        String sql = "SELECT * FROM participacao WHERE id=?";

        try (Connection conexao = ConectaBD.conectar();
             PreparedStatement ps = conexao.prepareStatement(sql)) {

            // Preenche o parâmetro '?' com o id buscado
            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                // Se houver registro correspondente, monta e retorna o QuizBean
                if (rs.next()) {
                    return montar(rs);
                }
            }
        }
        // Retorna null quando nenhum registro é encontrado para o id informado
        return null;
    }

    /**
     * Método auxiliar privado que converte a linha atual de um {@link ResultSet}
     * em um objeto {@link QuizBean} populado com id, nome e respostas R1 a R8.
     *
     * @param rs ResultSet posicionado em uma linha válida
     * @return objeto {@link QuizBean} preenchido
     * @throws SQLException se ocorrer erro ao ler alguma coluna do ResultSet
     */
    private QuizBean montar(ResultSet rs) throws SQLException {
        QuizBean q = new QuizBean();
        q.setId(rs.getInt("id"));
        q.setNome(rs.getString("nome"));
        q.setR1(rs.getInt("R1"));
        q.setR2(rs.getInt("R2"));
        q.setR3(rs.getInt("R3"));
        q.setR4(rs.getInt("R4"));
        q.setR5(rs.getInt("R5"));
        q.setR6(rs.getInt("R6"));
        q.setR7(rs.getInt("R7"));
        q.setR8(rs.getInt("R8"));
        return q;
    }

}