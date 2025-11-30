$INCLUDE(REG52.H)
			count EQU -3d
Org 0h
			mov SCON, #42h
			anl PCON, #7Fh
			mov TMOD, #20h
			mov TL1, #count
			mov TH1, #count
			setb TR1
restart:	mov a, #20h
loop:		acall OUTCHR
			inc a
			cjne a, #7Fh, loop
			sjmp restart
;-----------------------
;OUTCHR
;subroutine to recieve data from the serial port
;inputs: P, A
;outputs: data to SBUF
;destroys: A, C, P
;------------------------
OUTCHR:
			mov c, p
			cpl c
			mov acc.7, c
again:		jnb TI, again
			clr TI
			mov SBUF, a
			clr acc.7
			ret
;-----------------------
;INCHAR
;subroutine to send data out of the serial port
;inputs: none
;outputs: A
;destroys: A
;------------------------
INCHAR:
			jnb RI, $
			clr RI
			mov a, SBUF
			mov c, p
			cpl c
			clr acc.7
			ret
End


