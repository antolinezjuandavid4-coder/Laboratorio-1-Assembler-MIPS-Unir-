# Programa para encontrar el número menor
# Autor: Juan David
# Pide al usuario entre 3 y 5 números y muestra el menor

.data
msg_cant: .asciiz "¿Cuántos números deseas comparar? (3-5): "
msg_num:  .asciiz "Ingresa un número: "
msg_res:  .asciiz "El número menor es: "

.text
.globl main

main:
    # Pedir cantidad de números
    li $v0, 4
    la $a0, msg_cant
    syscall

    li $v0, 5
    syscall
    move $t0, $v0   # Guardar cantidad en $t0

    li $t1, 0       # contador
    li $t2, 99999   # menor inicial (valor muy alto)

loop:
    beq $t1, $t0, fin

    # Pedir número
    li $v0, 4
    la $a0, msg_num
    syscall

    li $v0, 5
    syscall
    move $t3, $v0   # número ingresado

    # Comparar si es menor
    bgt $t3, $t2, continuar
    move $t2, $t3

continuar:
    addi $t1, $t1, 1
    j loop

fin:
    # Mostrar resultado
    li $v0, 4
    la $a0, msg_res
    syscall

    li $v0, 1
    move $a0, $t2
    syscall

    li $v0, 10
    syscall
