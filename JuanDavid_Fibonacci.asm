# Programa para generar la serie Fibonacci y su suma
# Autor: Juan David
# Pide al usuario cuántos números desea generar

.data
msg_cant: .asciiz "¿Cuántos números de la serie Fibonacci deseas? "
msg_res:  .asciiz "Serie Fibonacci: "
msg_sum:  .asciiz "\nSuma total: "

.text
.globl main

main:
    # Pedir cantidad
    li $v0, 4
    la $a0, msg_cant
    syscall

    li $v0, 5
    syscall
    move $t0, $v0   # Cantidad

    # Inicializar
    li $t1, 0   # primero
    li $t2, 1   # segundo
    li $t3, 0   # contador
    li $t4, 0   # suma total

    # Mostrar mensaje
    li $v0, 4
    la $a0, msg_res
    syscall

fibonacci_loop:
    beq $t3, $t0, fin

    # Imprimir número actual
    li $v0, 1
    move $a0, $t1
    syscall

    # Espacio
    li $v0, 11
    li $a0, 32
    syscall

    # Sumar al total
    add $t4, $t4, $t1

    # Calcular siguiente
    add $t5, $t1, $t2
    move $t1, $t2
    move $t2, $t5

    # Incrementar contador
    addi $t3, $t3, 1
    j fibonacci_loop

fin:
    # Mostrar suma
    li $v0, 4
    la $a0, msg_sum
    syscall

    li $v0, 1
    move $a0, $t4
    syscall

    li $v0, 10
    syscall
