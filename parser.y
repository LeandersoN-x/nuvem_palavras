%{
#include <stdio.h>
#include <stdlib.h>
#include "dsl.h"
#include <string.h>
extern int line_num;  /* acessa a variavel de contagem de linhas definida no flex */
int  yylex(void); /* função do scanner, fornece os tokens ao parser */
void yyerror(const char *s); /* função para tratar e imprimir erros sintaticos */
%}

/* permite que os tokens e os nao terminais carreguem valores semanticos de diferentes tipos
    num	int	    >  Valores numéricos, como frequências e quantidade de palavras.
    str	char *	>  Strings, como nomes de arquivos e mapas de cores.
    sl	StrList	>  Lista de palavras a serem ignoradas.
*/
%union {
    int      num;
    char    *str;
    StrList  sl;
}

%token CARREGA IGNORA FREQ_MIN FREQ_MAX MIN_LEN RENDERIZA
%token NUVEM TOP COLORMAP SAIDA SEMI COMMA
%token <num> NUM            /*define que o token NUM possua valor semantico do tipo num correspondente ao campo num da uniao */
%token <str> STRING  /*define que o token STRING possua valor semantico do tipo char* */
%type  <sl>  stop_list  /*define que o não terminal stop_list possua valor semantico do tipo StrList */

%%

programa:
        comandos              { emit_python(&cfg); }
    ;

comandos:
        comando
      | comandos comando
    ;

comando:
        load_stmt
      | ignore_stmt
      | freq_stmt
      | render_stmt
    ;

load_stmt:
        CARREGA STRING SEMI   { cfg.source = $2; }
    ;

ignore_stmt:
        IGNORA stop_list SEMI
        {
            if ($2.n == 1 &&
                strlen($2.items[0]) >= 4 &&
                strcmp($2.items[0] + strlen($2.items[0]) - 4, ".txt") == 0)
            {
                cfg.stopwords = load_stopwords_file($2.items[0]);
            }
            else
            {
                cfg.stopwords = $2;
            }
        }
    ;

stop_list:
        STRING                {
                                  StrList l = {0};
                                  add_to_list(&l, $1);
                                  $$ = l;
                              }
      | stop_list COMMA STRING {
                                  add_to_list(&$1, $3);
                                  $$ = $1;
                              }
    ;

freq_stmt:
        FREQ_MIN NUM SEMI     { cfg.freq_min = $2; cfg.has_freq_min = 1; }
      | FREQ_MAX NUM SEMI     { cfg.freq_max = $2; cfg.has_freq_max = 1; }
      | MIN_LEN  NUM SEMI     { cfg.min_len  = $2; cfg.has_min_len  = 1; }
    ;

render_stmt:
        RENDERIZA NUVEM TOP NUM
          COLORMAP STRING SAIDA STRING SEMI
        {
            cfg.max_words = $4;
            cfg.colormap  = $6;
            cfg.output    = $8;
        }
    ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Erro sintatico (linha %d): %s\n", line_num, s);
}
