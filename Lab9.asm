$INCLUDE(REG52.H)
tmrcount EQU -9216d
Org 00h
ljmp main
Org 0003h
ljmp IE0ISR
Org 0013h
ljmp IE1ISR
Org 002Bh
ljmp T2ISR
Org 0030h
main:		mov T2CON, #00h
			mov TH2, #HIGH tmrcount
			mov TL2, #LOW tmrcount
			mov RCAP2H, #HIGH tmrcount
			mov RCAP2L, #LOW tmrcount
			setb IT0						//Init ext. interrupts for edge level
			setb IT1
			setb P1.0						//Init displays
			setb P1.1
			setb P1.2
			setb P1.3
			setb P3.2						//Init Start/Stop button input
			setb P3.3						//Init Reset button input
			mov IE, #10100101b
			mov R2, #00h
			mov R3, #00h
run:		acall Update7segs				//Cont. updates display digits
			sjmp run

IE0ISR:		jb F0, cont						// Start&Stop ISR
			setb F0
			clr TR2
			sjmp out1
cont:		clr F0
			setb TR2
out1:		RETI

IE1ISR:		clr TR2							// Reset ISR
			mov R2, #00h
			mov R3, #00h
			mov P0, #3Fh
			mov TH2, #HIGH tmrcount
			mov TL2, #LOW tmrcount
			setb F0
			RETI

T2ISR:		clr TF2							// Tested all rollovers in debug, it works
			mov a, R2
			add a, #01h
			DA a
			jc roll
			mov R2, a
			sjmp out
roll:		mov R2, #00h
			mov a, R3
			addc a, R2
			DA a
			jc roll2
			mov R3, a
			sjmp out
roll2:		mov R2, #00h
			mov R3, #00h
out:		RETI


;-----------------------------------------------------------------------------------------------------------
;Update7segs
;Updates the 4 seven segments with the current time, loops cont. from "run" for illusion of stationary time
;inputs: P1.0-3, R7-4
;outputs: P0 display
;destroys: R7-4
;-----------------------------------------------------------------------------------------------------------
Update7segs:
			clr P1.0
			clr P1.1
			clr P1.2
			clr P1.3
			NOP
			NOP
			acall BCDtoSevSeg
			mov P0, R7
			setb P0.7
			setb P1.3
			clr P1.0
			clr P1.1
			clr P1.2
			NOP
			NOP
			acall BCDtoSevSeg
			clr P1.3
			mov P0, R6
			clr P0.7 //decimal point
			setb P1.2
			clr P1.0
			clr P1.1
			clr P1.3
			NOP
			NOP
			acall BCDtoSevSeg
			clr P1.2
			mov P0, R5
			setb P0.7
			setb P1.1
			clr P1.0
			clr P1.2
			clr P1.3
			NOP
			NOP
			acall BCDtoSevSeg
			clr P1.1
			mov P0, R4
			setb P0.7
			setb P1.0
			NOP
			NOP
			RET
;------------------------------------------------------------------------------------------------------------
;BCDtoSevSeg
;Converts the digits of the count into BCD with the sevsegCode LUT and then stores them in R7-4
;inputs: R2, R3, a
;outputs: R7 (10s digit), R6 (1s digit), R5 (.1s digit), R4 (.01s digit)
;destroys: Acc, R7-4
;-------------------------------------------------------------------------------------------------------------
BCDtoSevSeg:

			mov a, R3
			swap a
			anl a, #0Fh
			mov dptr, #sevsegCode
			movc a, @a+dptr
			cpl a
			mov R7, a					//10s digit in R7

			mov a, R3
			anl a, #0Fh
			mov dptr, #sevsegCode
			movc a, @a+dptr
			cpl a
			mov R6, a					// 1s digit in R6

			mov a, R2
			swap a
			anl a, #0Fh
			mov dptr, #sevsegCode
			movc a, @a+dptr
			cpl a
			mov R5, a					// .1s digit in R5

			mov a, R2
			anl a, #0Fh
			mov dptr, #sevsegCode
			movc a, @a+dptr
			cpl a
			mov R4, a					// .01s digit in R4
			RET
sevsegCode:	db 3Fh, 06h, 5Bh, 4Fh, 66h, 6Dh, 7Dh, 07h, 7Fh, 6Fh
END