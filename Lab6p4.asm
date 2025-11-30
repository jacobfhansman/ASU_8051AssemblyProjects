$INCLUDE(REG52.H)

Org 0h
				setb P1.0	//event counter button & dis0
				setb P1.1	//capture button & dis1
				clr P1.3	//dis3
				clr P1.2	//dis2
				clr a
				mov T2CON, #00001011b
				setb TR2
wait:			jnb EXF2, wait
				acall Ato7seg
				clr EXF2
				mov TH2, #00h
				mov TL2, #00h
				sjmp wait
;----------------------------------------------------------
;Ato7seg
;A subroutine to gather the count from the event counter and then send that value to Hex2sevenseg
;inputs: RCAP2L, a
;outputs: P0
;destroys: ACC
;-----------------------------------------------------------
Ato7seg:		mov a, RCAP2L
				anl a, #0Fh
				acall Hex2sevenseg
				mov P0, a
				clr a
				ret
;-------------------------------------------------------------
;Hex2sevenseg
;A subroutine that takes ACC input from Ato7seg and converts it to the appropriate 7 segment display code (Active low)
;inputs: A
;outputs: A
;destroys: A
;-------------------------------------------------------------
Hex2sevenseg:	mov dptr, #SevSegCode
				movc a, @a+dptr
				cpl a
				ret
SevSegCode:		db 3Fh, 06h, 5Bh, 4Fh, 66h, 6Dh, 7Dh, 07h, 7Fh, 6Fh, 77h, 7Ch, 39h, 5Eh, 79h, 71h
End