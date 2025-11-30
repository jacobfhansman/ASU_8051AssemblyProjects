$INCLUDE(REG52.H)
count EQU -3d
Org 0h
		ljmp main
Org 0023h
		ljmp SPISR
Org 0030h
main:	mov SCON, #50h
		anl PCON, #7Fh
		mov TMOD, #20h
		mov TL1, #count
		mov TH1, #count
		setb TR1
		mov IE, #90h
		sjmp $
SPISR:	jb TI, clearTI
		clr RI
		mov a, SBUF
		mov c, p
		cpl c
		mov F0, c
		clr acc.7
		cjne a, #61h, next
next:	jc goahead
		cjne a, #7Bh, next2
next2:	jnc goahead
		;ov a, R6
		clr c
		subb a,#20h
goahead:mov c, F0
		mov c, p
		cpl c
		mov acc.7, c
		mov SBUF, a
		clr acc.7
		sjmp done
clearTI:clr TI
done:	RETI
END