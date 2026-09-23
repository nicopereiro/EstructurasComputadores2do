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
  la $t1, a #cargo en t1 el array a 
  la $t2, b #cargo en t2 el array b 
  la $t3, c #cargo en t3 el array c  
loop:
  lwc1 $f0, 0($t1)       #cargo en f0 el primer valor de a
  lwc1 $f2, 0($t2)       #cargo en f2 el primer valor de b 
  
  mul.s $f4, $f0, $f2    #multiplico el f0 con f2
  
  swc1 $f4, 0($t3)       #guardo el valor de f4 en la primera pos de t3
  sub.s $f5, $f5, $f4    #resto f5 - menos el valor de la multiplicacion 
  addi $t1, $t1, 4       #avanzo uno posicion en a 
  addi $t2, $t2, 4       #avanzo uno posicion en b 
  addi $t3, $t3, 4       #avanzo uno posicion en c 
  addi $t0, $t0, 1       #avanzo uno posicion en el contador 
  
  slti $t4, $t0, 12      #pongo un uno en t4 si t0 es menor a 12
  bne $t4, $0, loop      #si t4 es distinto a 0 entro en el loop
  nop
end:
  addi $v0, $0, 10
  syscall 
  
#OPTIMIZADO POR MI   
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
  la $t1, a #cargo en t1 el array a 
  la $t2, b #cargo en t2 el array b 
  la $t3, c #cargo en t3 el array c  
loop:
  lwc1 $f0, 0($t1)       #cargo en f0 el primer valor de a
  lwc1 $f2, 0($t2)       #cargo en f2 el primer valor de b 
  addi $t1, $t1, 4       #avanzo uno posicion en a 
  
  mul.s $f4, $f0, $f2    #multiplico el f0 con f2
  addi $t2, $t2, 4       #avanzo uno posicion en b
  addi $t0, $t0, 1       #avanzo uno posicion en el contador 
  slti $t4, $t0, 12      #pongo un uno en t4 si t0 es menor a 12
  swc1 $f4, 0($t3)       #guardo el valor de f4 en la primera pos de t3
  
  sub.s $f5, $f5, $f4    #resto f5 - menos el valor de la multiplicacion 
  
  bne $t4, $0, loop      #si t4 es distinto a 0 entro en el loop
  addi $t3, $t3, 4       #avanzo uno posicion en c 
  
end:
  addi $v0, $0, 10
  syscall   
