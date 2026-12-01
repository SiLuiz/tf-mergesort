#   main        -> inicializa $a0, $a1, $a2 e chama merge_sort
#   merge_sort  -> recursiva: divide o vetor ao meio e chama merge
#   merge       -> aninhada (folha): junta as duas metades ordenadas usando trocas simples (bubble) locais
#   $a0 = endereco base do vetor
#   $a1 = esq, $a2 = dir, $a3 = meio (chamada de merge)
#   $s0 = meio (preservado)

        .data
array:  .word   38, 27, 43, 3, 9, 82, 10   # exemplo do pdf
size:   .word   7

msg_antes:  .asciiz "original: "
msg_depois: .asciiz "ordenado: "
espaco:     .asciiz " "
nl:         .asciiz "\n"

        .text
        .globl  main

main:
        # imprime o original
        la      $a0, msg_antes
        li      $v0, 4
        syscall
        jal     print_array

        # parametros merge_sort(array, 0, size-1)
        la      $a0, array          # $a0 = &array[0]
        li      $a1, 0              # $a1 = esq = 0
        lw      $a2, size           # $a2 = tamanho
        addi    $a2, $a2, -1        # $a2 = dir = tamanho - 1
        jal     merge_sort

        # imprime o ordenado
        la      $a0, msg_depois
        li      $v0, 4
        syscall
        jal     print_array

        li      $v0, 10             # saida
        syscall

# merge_sort(int *v, int esq, int dir) recursiva
#   $a0 = v, $a1 = esq, $a2 = dir
merge_sort:
        # b.0 - empilha $ra, $a0, $a1, $a2 e $s0
        addi    $sp, $sp, -20 # reserva 20 bits
        sw      $ra, 16($sp)
        sw      $a0, 12($sp)
        sw      $a1, 8($sp)
        sw      $a2, 4($sp)
        sw      $s0, 0($sp)

        # b.1 se esq >= dir nao ha o que ordenar, retorna
        bge     $a1, $a2, ms_fim
        # b.2 meio = (esq + dir) / 2, guarda em $s0
        add     $s0, $a1, $a2
        sra     $s0, $s0, 1         # divisao por 2 
        # b.3 recursao 1: merge_sort(v, esq, meio)
        move    $a2, $s0
        jal     merge_sort
        # b.4 recursao 2: merge_sort(v, meio + 1, dir)
        lw      $a2, 4($sp)         # dir
        addi    $a1, $s0, 1         # esq = meio + 1
        jal     merge_sort
        # b.5 merge(v, esq, meio, dir)
        lw      $a0, 12($sp)
        lw      $a1, 8($sp)        # esq
        move    $a2, $s0         # meio
        lw      $a3, 4($sp)       # dir
        jal     merge

ms_fim:
        # b.6 restaura a pilha, inverso de b.0
        lw      $s0, 0($sp)
        lw      $a2, 4($sp)
        lw      $a1, 8($sp)
        lw      $a0, 12($sp)
        lw      $ra, 16($sp)
        addi    $sp, $sp, 20
        jr      $ra


# merge(int *v, int esq, int meio, int dir): folha
# não empilha
# $a0 = v, $a1 = esq, $a2 = meio, $a3 = dir
merge:
        addi    $t0, $a2, 1         # j = meio + 1

mg_loop_j:
        bgt     $t0, $a3, mg_fim    # j = meio+1 ate dir
        move    $t1, $t0            # k = j

mg_loop_k:
        ble     $t1, $a1, mg_prox_j # k > esq?
        sll     $t2, $t1, 2         # $t2 = k * 4
        add     $t2, $a0, $t2       # $t2 = &v[k]
        lw      $t3, -4($t2)        # $t3 = v[k-1]
        lw      $t4, 0($t2)         # $t4 = v[k]
        ble     $t3, $t4, mg_prox_j # no lugar, prox j
        sw      $t4, -4($t2)        # troca v[k-1] <> v[k]
        sw      $t3, 0($t2)
        addi    $t1, $t1, -1        # k--
        j       mg_loop_k

mg_prox_j:
        addi    $t0, $t0, 1         # j++
        j       mg_loop_j

mg_fim:
        jr      $ra

# imprime o resultado
print_array:
        la      $t0, array
        lw      $t1, size
        li      $t2, 0
pa_loop:
        bge     $t2, $t1, pa_fim
        lw      $a0, 0($t0)
        li      $v0, 1
        syscall
        la      $a0, espaco
        li      $v0, 4
        syscall
        addi    $t0, $t0, 4
        addi    $t2, $t2, 1
        j       pa_loop
pa_fim:
        la      $a0, nl
        li      $v0, 4
        syscall
        jr      $ra
