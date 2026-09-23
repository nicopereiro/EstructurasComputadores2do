.data
n: .word 8
v: .float 3.2
a: .float 1, 2, 3, 4, 5, 6, 7, 8
x: .space 4

.text
.globl main
main:

la $t1, v                 #carga en t1 el array v
lwc1 $f4, 0($t1)          #carga
la $t1, n
lw $t1, 0($t1)
la $a0, a
sll $t3, $t1, 2
add $t1, $a0, $t3
la $s0, x

loop:
lwc1 $f0, 0($a0)
mul.s $f0, $f0, $f4
swc1 $f0, 0($a0)
addi $t3, $t3, 1
addi $a0, $a0, 4
bne $t1, $a0, loop
nop

end:
swc1 $f0, 0($s0)
sw $t3, 0($a0)
addi $v0, $0, 10
syscall
