.text
.globl main

main:
  la $t0, array    #t0 = array 
  la $t4, count    #t4 = contador = 6
  lw $t1, 0($t4)   #t1 = contador
  addi $t2, $0, 0  #t2 = 0
  addi $t0, $t0, 20  #t0 = lo q haya en el array + 20

Loop:

  lw $t3, 0($t0)     #t3 primera pos del array (q en verdad es 20)
  addi $t1, $t1, -1  #count --
  add $t2, $t3, $t2  #t2 = t2 + t3 (acu)
  
  addi $t0, $t0, -4 #retrocedo una posicion en array
  
  bne $t1, $0, Loop  #si el contador es distinto a cero sigo
  sw $t2, 0($t4) #guardo en t2 la primera pos de t4
    
end:
  addi $v0, $0, 10
  syscall

.data
  array: .word 3, 4, 9, 8, 5, 1, 3
  count: .word 6
  
 
