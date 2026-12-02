package util;

/**
 * Classe utilitária para sanitização/escape de texto antes da renderização em HTML.
 * Ajuda a prevenir ataques XSS (Cross-Site Scripting) evitando que caracteres especiais
 * digitados pelo usuário (como '<', '>', '&', '"' ou '\'') sejam interpretados como
 * marcação HTML ou código executável no navegador.
 */
public class Html {

    /**
     * Converte caracteres especiais HTML em suas respectivas entidades HTML.
     *
     * @param texto string original (pode vir nula ou conter caracteres especiais)
     * @return string segura para exibição em páginas HTML/JSP (ou "" se texto for null)
     */
    public static String escapar(String texto) {
        // Evita NullPointerException retornando string vazia quando o valor for nulo
        if (texto == null) {
            return "";
        }
        // Substitui '&' primeiro para não alterar o '&' das entidades geradas nas substituições seguintes
        return texto.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }

}