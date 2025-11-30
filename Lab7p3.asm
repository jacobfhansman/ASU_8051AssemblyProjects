$INCLUDE(REG52.H)
			count EQU -3d
Org 0h
			mov SCON, #42h
			anl PCON, #7Fh
			mov TMOD, #20h
			mov TL1, #count
			mov TH1, #count
			setb TR1
			mov R7, #64h			//To loop 100 times
clear:		mov a, #1Bh
			acall OUTCHR
			mov a, #5Bh
			acall OUTCHR
			mov a, #32h
			acall OUTCHR
			mov a, #4Ah
			acall OUTCHR
			clr a
NameLoop:
write:		push 0E0h
			mov dptr, #myname
			movc a, @a+dptr
			acall OUTCHR
			mov R6, a
			pop 0E0h
			inc a
			cjne R6, #00h, write
			clr a
			djnz R7, NameLoop
			sjmp $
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

myname:		db 'Jacob',0Ah,0Dh,00h
End


