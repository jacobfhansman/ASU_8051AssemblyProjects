org 0h
	//Problem 1
	mov A, #85d
	mov B, #34d
	mul AB
	
	//Problem 2
	mov a, #25d
	mov b, #6d
	div ab
	
	//Problem 3
	  mov R0, #60h
loop: mov @R0, #33h
      inc R0
	  cjne R0, #80h, loop
	  
	//Problem 4
	   sjmp here1
here1: nop
       ajmp here2
here2: nop
       ljmp here3
here3: nop
       sjmp here1
	   
	 //Problem 5
	 mov a, #20h
	 mov 7Fh, #10h
	 add a, 7Fh
	 mov R0, #7Fh
	 add a, @R0
	 mov R7, #15h
	 add a, R7
	 add a, #35h
	 
	 //Problem 6
	 mov 40h, #20h
	 mov 41h, #0F0h
	 mov 42h, #10h
	 mov 43h, #11h
	 mov A, 43h
	 add A, 41h
	 mov 45h, a
	 mov A, 42h
	 addc A, 40h
	 mov 44h, A
	 
	 //Problem 7
	 mov 40h, #01h
	 mov 41h, #70h
	 mov 42h, #00h
	 mov 43h, #80h
	 mov a, 41h
	 clr c
	 subb a, 43h
	 mov 45h, a
	 mov a, 40h
	 subb a, 42h
	 mov 44h, a
	 
	 //Problem 8
	  mov dptr, #2300h
	  dec dpl
	  mov R7, dpl
	  cjne R7, #0FFh, skip
	  dec dph
skip: nop

     //Problem 9
	 mov A, #41h
	 add A, #3
	 da A
	 mov A, #59h
	 add A, #1
	 da A
	 mov A, #19h
	 add A, #8
	 da A
	 
	 //Problem 10
	 mov A, #67d
	 mov B, #10d
	 div AB
	 swap A
	 add A, B
	 
	 //Problem 11
	 mov a, #01000001b
	 rr a
	 rl a
	 rrc a
	 rlc a
	 
	 //Problem 12
	 mov 30h, #12h
	 mov a, #34h
	 xch a, 30h
	 mov R0, #30h
	 xchd a, @R0
	 mov 0F0h, #46h
	 mov R0, #0F0h
	 xchd a, @R0
	 
	 //Problem 13
	 mov dptr, #10F4h
	 movx a, @dptr
	 mov R6, a
	 inc dptr
	 movx a, @dptr
	 mov R7, a
	 
	 
END
	 