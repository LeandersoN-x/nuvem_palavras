#ifndef DSL_H
#define DSL_H

/* esse arquivo define as estruturas de dados utilizadas pelo compilador e
  declara as funções compartilhadas entre os arquivos C*/


/* essa estrutura implementa apenas uma lista dinamica de strings
 guarda ponteiro para um vetor de strings, quantos elementos estão na lista e a capacidade alocada da lista
 com isso, realocamos a lista dinamicamente dobrando seu tamanho (essa implementação está no codegen)
*/
typedef struct {
    char **items;
    int n;
    int cap;
} StrList;


/* essa estrutura centraliza as configs do programa, as ações semanticas do bison armazenam os parametros nela.
   o codegen consulta essa estrutura para produzir o programa python
*/
typedef struct {
    char    *source;
    StrList  stopwords;
    int      freq_min, freq_max, min_len, max_words;
    int      has_freq_min, has_freq_max, has_min_len;
    char    *colormap;
    char    *output;
} Config;

extern Config cfg; /* declara que existe uma variavel global cfg definida em outro arquivo c (está no codegen)*/

void add_to_list(StrList *l, const char *s);  /*declara a função responsável por adicionar na lista */
void emit_python(const Config *c); /*declara a função responsável por gerar o código python*/
StrList load_stopwords_file(const char *path); /*declara a função responsável por carregar as stopwords a partir de um txt*/

#endif
