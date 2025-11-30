Org 0h
		mov TMOD, #02h
		mov TH0, #-46d
		mov TL0, #-46d
		setb TR0
loop:	jnb TF0, loop
		clr TF0
		cpl P1.1
		sjmp loop
End