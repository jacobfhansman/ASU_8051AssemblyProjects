count EQU -61440d
red EQU 11111110b
yellow EQU 11111101b
green EQU 11111011b
Org 0h
		mov TMOD, #01h			//Timer 0, Mode 1
run:	mov P0, #green
		mov P1, #red
		acall delay
		mov P0, #yellow
		mov P1, #red
		acall delay
		mov P0, #red
		mov P1, #green
		acall delay
		mov P0, #red
		mov P1, #yellow
		acall delay
		sjmp run
;---------------------------------------------------------------------------------
;Delay
;Delays when called for approximately 1 second, utilizes 15x loop multiplier
;inputs: Timer 0, ACC
;outputs: nothing
;destroys: ACC
;---------------------------------------------------------------------------------
delay:			clr a
		loop:	mov TH0, #HIGH count
				mov TL0, #LOW count
				setb TR0
		wait:	jnb TF0, wait
				clr TR0
				clr TF0
				inc a
				cjne a, #10h, loop		//15x loop multiplier
				clr a
				ret
End