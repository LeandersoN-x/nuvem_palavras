# Entrada de exemplo para a DSL nuvem-dsl
CARREGA "feedback.txt";

IGNORA "stopwords.txt";

FREQ_MIN 2;
MIN_LEN 3;

RENDERIZA NUVEM TOP 50 COLORMAP "viridis" SAIDA "nuvem.png";
