# Salto retardado
# Unidad de suma en punto flotante segmentada con latencia 2
# Unidad de multiplicación en punto flotante segmentada con latencia 4
# Unidad de división en punto flotante no segmentada con latencia 7



.data
n: .word 10
a: .float 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
b: .float 1, 2, 3, 1, 2, 3, 1, 2, 3, 1
c: .space 40

.text
.globl main

main:
  la $t0, n
  lw $t0, 0($t0)
  la $t1, a
  la $t2, b
  la $t3, c
loop:
  lwc1 $f0, 0($t1)
  lwc1 $f2, 0($t2)
  sub.s $f4, $f0, $f2
  swc1 $f4, 0($t3)
  addi $t1, $t1, 4
  addi $t2, $t2, 4
  addi $t3, $t3, 4
  addi $t0, $t0, -1
  bne $t0, $0, loop
  nop
end:
  addi $v0, $0, 10
  syscall
  
  
#OPTIMIZADO


.data
n: .word 10
a: .float 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
b: .float 1, 2, 3, 1, 2, 3, 1, 2, 3, 1
c: .space 40

.text
.globl main

main:
  la $t0, n        #t0 = contador
  lw $t0, 0($t0)   #t0 = contador
  la $t1, a        #t1 = a
  la $t2, b        #t2 = b
  la $t3, c        #t3 = c
loop:
  lwc1 $f0, 0($t1)       #f0 = a[i]
  lwc1 $f2, 0($t2)       #f2 = b[i]
  lwc1 $f5, 4($t1)       #f5 = a[i]
  lwc1 $f6, 4($t2)       #f6 = b[i]
  addi $t1, $t1, 8       #avanzo en a
  sub.s $f4, $f0, $f2    #f4 = a[i] - b[i]
  addi $t2, $t2, 4       #avanzo en b
  swc1 $f4, 0($t3)       #t3[i] = f4
  
  sub.s $f7, $f5, $f6    #f4 = a[i] - b[i]
  addi $t2, $t2, 8      #avanzo en b
  swc1 $f7, 4($t3)       #t3[i] = f4
  
  
  addi $t0, $t0, -2      #recorto el contador
  bne $t0, $0, loop      #si count !! 0 entonces sigo loop 
  
  addi $t3, $t3, 4       #avanzo en c
end:
  addi $v0, $0, 10
  syscall
