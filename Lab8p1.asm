$INCLUDE(REG52.H)
count EQU -450d
Org 0h
		ljmp main
Org 000Bh
		ljmp T0ISR
ORg 0030h
main:	mov TMOD, #01h
		mov TH0, #HIGH count
		mov TL0, #LOW count
		mov IE, #82h
		setb TR0
		setb TF0
		sjmp $
T0ISR:	clr TR0
		mov TH0, #HIGH count
		mov TL0, #LOW count
		setb TR0
		cpl P1.1
		RETI
END