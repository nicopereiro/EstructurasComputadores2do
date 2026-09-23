# Salto retardado
# Unidad de suma en punto flotante segmentada con latencia 2
# Unidad de multiplicación en punto flotante segmentada con latencia 4
# Unidad de división en punto flotante no segmentada con latencia 7


.data
a: .float 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12
b: .float 1, 2, 3, 1, 2, 3, 1, 2, 3, 1, 2, 3
c: .space 48

.text
.globl main

main:
  la $t1, a
  la $t2, b
  la $t3, c
addi $t0, $t0, 2
loop:
  lwc1 $f0, 0($t1) #1
  lwc1 $f1, 4($t1) #2
  lwc1 $f2, 0($t2) #1
  lwc1 $f3, 4($t2) #2
  mul.s $f4, $f0, $f2 #1
  mul.s $f5, $f1, $f3 #2
  addi $t1, $t1, 8
  addi $t2, $t2, 8
  slti $t4, $t0, 12
  swc1 $f4, 0($t3) #1
  swc1 $f5, 4($t3) #2
 
  
  
  
addi $t3, $t3, 8
  bne $t4, $0, loop
  addi $t0, $t0, 2
end:
  addi $v0, $0, 10
  syscall 
