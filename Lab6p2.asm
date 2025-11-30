count EQU -449d
Org 0h
		mov TMOD, #10h
loop:	mov TH1, #HIGH count			//Instruction delay corrected reload time
		mov TL1, #LOW count
		setb TR1
wait:	jnb TF1, wait
		clr TR1
		clr TF1
		cpl P1.1
		sjmp loop
End