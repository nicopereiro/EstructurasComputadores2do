OPTIMIZACION PIBE
.data
n: .word 8
v: .float 3.2
a: .float 1, 2, 3, 4, 5, 6, 7, 8
x: .space 4

.text
.globl main
main:
la $t0, v           
lwc1 $f4, 0($t0)    
la $t1, n           
lw $t1, 0($t1)      
la $t0, a           
la $s0, x          

loop:
lwc1 $f0, 0($t0)        
mul.s $f0, $f0, $f4    
swc1 $f0, 0($t0)       

lwc1 $f2, 4($t0)        
mul.s $f2, $f2, $f4
swc1 $f2, 4($t0)

addi $t0, $t0, 8
addi $t1, $t1, -2
bne $t1, $zero, loop
nop

end:
swc1 $f2, 0($s0)
addi $v0, $zero, 10
syscall
