#include <stdio.h>

extern FILE *yyin; // variavel utilizada pelo scanner para determinar a entrada a ser analisada
int yyparse(void); // função que inicia o processo de analise sintatica

// argc  --> quantidade de argumentos.
// argv --> vetor de argumentos. Quando se executa ./nuvem-dsl exemplo.dsl, o argv[1] contem o nome do arquivo exemplo.dsl
int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *f = fopen(argv[1], "r"); // abre o arquivo exemplo.dsl no modo leitura
        if (!f) { perror(argv[1]); return 1; } // caso não consiga abrir o arquivo encerra o programa
        yyin = f; // define o arquivo como fonte de entrada para o flex
    }
    int r = yyparse(); // inicia a analise do programa dsl, aqui o bison requisita tokens ao flex e aplica as producoes do parser
    if (argc > 1) fclose(yyin); // depois da analise, fecha o arquivo
    return r;
}

//  o main apenas inicializa a entrada e chama o parser