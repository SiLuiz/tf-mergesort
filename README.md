# tf-mergesort
Trabalho Projetos - Merge Sort em MIPS

Trabalho executado no MARS 4.5
-
Vetor original: 38 27 43 3 9 82 10
Vetor ordenado: 3 9 10 27 38 43 82
-
Para execução:
1. Abra o 'mergesort.asm' no MARS 4.5
2. 'Run - Assemble' com F3 e depois 'Run - Go' com F5.
3. As saídas esperadas são as dos vetores citadas acima.
-
Estrutura (comentários presentes no código)
#   main        -> inicializa $a0, $a1, $a2 e chama merge_sort
#   merge_sort  -> recursiva: divide o vetor ao meio e chama merge
#   merge       -> aninhada (folha): junta as duas metades ordenadas usando trocas simples (bubble) locais

