package util;

import java.util.Locale;

/**
 * Classe utilitária para formatação de valores percentuais em dois contextos distintos:
 * exibição textual amigável ao usuário (padrão pt-BR, com vírgula) e geração de
 * valores numéricos para propriedades CSS (padrão Locale.US, com ponto decimal).
 */
public class Formato {

    /**
     * Formata um valor percentual para exibição textual no padrão brasileiro.
     *
     * @param valor percentual numérico (ex.: 62.5)
     * @return string formatada com 1 casa decimal, vírgula e símbolo '%' (ex.: "62,5%")
     */
    public static String percentual(double valor) {
        // Força Locale pt-BR para garantir separador decimal por vírgula independentemente da máquina/JVM
        return String.format(Locale.forLanguageTag("pt-BR"), "%.1f%%", valor);
    }

    /**
     * Formata um valor numérico com ponto decimal para uso em estilos CSS (ex.: largura de barra).
     *
     * @param valor valor numérico (ex.: 62.5)
     * @return string formatada com 1 casa decimal usando '.' (ex.: "62.5"), segura para style="width:..%"
     */
    public static String larguraCss(double valor) {
        // Usa Locale.US para garantir '.' como separador decimal (vírgula quebraria a sintaxe CSS)
        return String.format(Locale.US, "%.1f", valor);
    }

}