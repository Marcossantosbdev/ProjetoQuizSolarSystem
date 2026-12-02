package util;

import java.sql.*;

/**
 * Classe responsável por estabelecer a conexão JDBC com o banco de dados MySQL.
 * Banco alvo: quizbd (script disponível em /banco/quizbd.sql).
 * Projeto: ProjPesqQuiz (Tomcat 8.5).
 */
public class ConectaBD {

    // String de conexão JDBC apontando para o banco 'quizbd' na porta padrão do MySQL (3306),
    // com parâmetros para desativar SSL, permitir recuperação de chave pública, definir UTC e UTF-8
    private static final String URL = "jdbc:mysql://localhost:3306/quizbd"
            + "?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"
            + "&useUnicode=true&characterEncoding=UTF-8";

    // Credenciais locais de acesso ao MySQL (ajuste conforme o ambiente, ex.: XAMPP/WAMP/MySQL Server)
    private static final String USUARIO = "root";
    private static final String SENHA = "";

    /**
     * Carrega o driver JDBC moderno do MySQL (8.x) e abre uma nova conexão com o banco 'quizbd'.
     *
     * @return instância ativa de {@link Connection} para o banco quizbd
     * @throws ClassNotFoundException se a biblioteca do driver MySQL não estiver no classpath/Libraries
     * @throws SQLException se ocorrer falha ao autenticar ou conectar ao servidor/banco de dados
     */
    public static Connection conectar() throws ClassNotFoundException, SQLException {
        // Carrega explicitamente o driver MySQL Connector/J 8.x (com.mysql.jdbc.Driver é legado/obsoleto)
        Class.forName("com.mysql.cj.jdbc.Driver");
        // Solicita e retorna a conexão JDBC usando URL, usuário e senha configurados
        return DriverManager.getConnection(URL, USUARIO, SENHA);
    }

}