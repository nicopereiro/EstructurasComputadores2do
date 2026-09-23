#ej1 parte de practicas
#PREGUNTAS:
#Calcular ciclos del codigo actual 440
#Optimizar codigo
#Calcular ciclos una vez optimizado el codigo

# Unidad de suma en punto flotante segmentada con latencia 2
# Unidad de multiplicación en punto flotante segmentada con latencia 4
# Unidad de división en punto flotante no segmentada con latencia 7

.data
n: .word 30
vin: .float 1, 1.00001
vout: .space 120
sum: .space 4

.text
.globl main

main:
  la $s4, n        #s4 = n
  la $s5, vin      #s5 = vin 
  la $s1, sum      #s1 = sum
  lw $t0, 0($s4)   #t0 = primera pos de n 
loop:
  lwc1 $f0, 0($s5)          #f0 = primera pos vin
  lwc1 $f1, 4($s5)          #f1 = segunda pos vin 
  mul.s $f12, $f0, $f1      #f12 = f0 * f1
  
  swc1 $f12, 8($s5)         #guardo f12 en 3ra pos de vin 
  addi $s5, $s5, 4          #adelanto una pos en vin 
  addi $t0, $t0, -1         #retrocedo una posicion en el contador 
  
  bne $t0, $0, loop         #si el contador es distinto de cero sigo en el loop 
  nop

  swc1 $f12, 0($s1)

  addi $v0, $0, 2   # Syscall 2: imprime float en $f12
  syscall
  addi $v0, $0, 10
  syscall
  
  
#OPTIMIZACION
.data
n: .word 30
vin: .float 1, 1.00001
vout: .space 120
sum: .space 4

.text
.globl main

main:
  la $s4, n        #s4 = n
  la $s5, vin      #s5 = vin 
  la $s1, sum      #s1 = sum
  lw $t0, 0($s4)   #t0 = primera pos de n, contador 
loop:
  lwc1 $f0, 0($s5)          #f0 = primera pos vin
  lwc1 $f1, 4($s5)          #f1 = segunda pos vin 
  
  lwc1 $f2, 8($s5)
  lwc1 $f2, 12($s5)
  
  mul.s $f12, $f0, $f1      #f12 = f0 * f1
  mul.s $f13, $f1, $f2
  
  swc1 $f12, 8($s5)         #guardo f12 en 3ra pos de vin 
  swc1 $f12, 12($s5)  
  
  addi $s5, $s5, 8          #adelanto una pos en vin 
  addi $t0, $t0, -2         #retrocedo una posicion en el contador 
  
  bne $t0, $0, loop         #si el contador es distinto de cero sigo en el loop 
  nop

  swc1 $f12, 0($s1)

  addi $v0, $0, 2   # Syscall 2: imprime float en $f12
  syscall
  addi $v0, $0, 10
  syscall  
  
