org 0h
	//Problem 1
	   mov a, #33h
here1: mov sp, #1Fh
       mov R7, #2
	   mov R6, #3
	   acall adder
	   ajmp here1
	   nop
	   nop
adder: push acc
       mov a, R7
	   add a, R6
	   mov R5, a
	   pop acc
	   ret
	   
	//Problem 2
	        mov a, #2
			mov dptr, #asciitable
			movc a, @a+dptr
			nop
			nop
asciitable: db 30h, 31h, 32h
	
	//Problem 3
	         mov a, #1
			 acall lookup
			 nop
			 nop
lookup:      inc a
             movc a, @a+pc
			 ret
asciitable2: db '012'
	
	//Problem 4
	       mov a, #2
		   mov dptr, #jumptable
		   rl a
		   jmp @a+dptr
		   nop
jumptable: ajmp case0
           ajmp case1
		   ajmp case2
		   ajmp case3
case0:     mov R7, #00h
           sjmp case0
case1:     mov R7, #11h
           sjmp case1
case2:     mov R7, #22h
           sjmp case2
case3:     mov R7, #33h
           sjmp case3
	
	//Problem 5
	mov c, 00h
	anl c, /08h
	mov 10h, c
	mov c, 08h
	anl c, /00h
	orl c, 10h
	
	//Problem 6
	  mov c, 20h
	  jnb 21h, skip
	  cpl c
skip: nop
	
	//Problem 7
	               mov a, #1Fh
				   cjne a, #20h, $+3
				   jnc AIsGreaterOrEqual
AIsLessThan:       nop
                   nop
				   sjmp skip2
AIsGreaterOrEqual: nop
                   nop
				   nop
skip2:             nop
	
	
	
end