org 0h

mov 5fh,#33h // Problem 1
mov a,5fh

mov R0,#5Fh // Problem 2
mov a, @R0

setb 07h // Problem 3

mov R5, #56h // Problem 4
mov a, #0AAh
add a, R5

setb 25h // Problem 5
anl c, 25h

mov R5, #8 // Problem 6
mov a, #9
add a, R5

setb RS1    // Problem 7
setb RS0 
mov R7, #22h

mov R7, #0FFh // Problem 8
mov a, #0Fh
add a, R7

mov a, #55h // Problem 9

clr P1.7 // Problem 10
setb 90h.7

wait: jb P1.5, wait // Problem 11
      nop
	  
repeat1: cpl P1.2 // Problem 12
	     ajmp repeat1

repeat2: mov c, P1.0 // Problem 13
         mov P1.1, c
		 ajmp repeat2
		 
repeat3: inc p1 // Problem 14
		 ajmp repeat3
		 
         mov R0, #5d // Problem 15
repeat4: djnz R0, repeat4
		 nop
		 
repeat5: mov c, P1.0 // Problem 16
         anl c, P1.1
		 orl c, P1.2
		 orl c, /P1.3
		 mov P3.0, c
		 ajmp repeat5

End