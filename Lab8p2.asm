$INCLUDE(REG52.H)
count EQU -61440d
NSG_EWR EQU 0F3h
NSY_EWR EQU 0F5h
NSR_EWG EQU 0DEh
NSR_EWY EQU 0EEh
EMER EQU 0F6h
EMERINP EQU P3.2
Org 0h
		ljmp main
Org 0003h
		ljmp IE0ISR
Org 0030h
main:	setb EMERINP
		mov T2CON, #00h
		mov TH2, #HIGH count
		mov TL2, #LOW count
		mov RCAP2H, #HIGH count
		mov RCAP2L, #LOW count
		mov R7, #00h
		setb TCON.0
		mov IE, #81h
runIt:	mov P1, #NSG_EWR
		acall delay
		mov P1, #NSY_EWR
		acall delay
		mov P1, #NSR_EWG
		acall delay
		mov P1, #NSR_EWY
		acall delay
		sjmp runIt
IE0ISR:	jb 01h, done
		mov a, P1
		mov P1,#EMER
		setb 01h
		sjmp first
done:	mov P1, a
		clr 01h
first:	RETI
;--------------------------------------------------
;DELAY
;subroutine to delay the lights for 1 second
;inputs: R7
;outputs: nothing
;destroys: R7
;--------------------------------------------------
Delay:
loop:	setb TR2
wait2:	jb 01h, wait2
		jnb TF2, wait2
		clr TR2
		clr TF2
		inc R7
		cjne R7, #0Fh, loop
		mov R7, #00h
RET
END