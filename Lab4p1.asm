Org 0h
		mov 2Fh, #01
		mov 30h, #02
		mov R0, #31h
loop:	mov @R0, #0h		//Sets 31h through 6Eh to 00h
		inc R0
		cjne R0, #6Fh, loop
		mov 6Fh, #03
		mov 70h, #04
		mov R1, #30h
sum:	add a, @R1			//Sums values in 30h through 6Fh, stores A
		inc R1				//in 71h after loop completion
		cjne R1, #70h, sum
		mov 71h, a
		sjmp $
End