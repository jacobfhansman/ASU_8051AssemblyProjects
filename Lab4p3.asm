SUM_AB	MACRO
		add a, 0F0h
		ENDM
		
Org 0h
		acall TOTAL
		sjmp $
;---------------------------------------------------------------------------
;subroutine TOTAL
;sums R1, R2, R3, & stores in R4
;input: R1, R2, R3 hold predetermined values
;output: sum of these registers is stored in R4
;destroys: nothing
;---------------------------------------------------------------------------
TOTAL:
		push 0E0h		//Preserves A & B registers
		push 0F0h
		push PSW
		mov a, R1
		mov b, R2
		SUM_AB			//Sum R1 & R2, store in A
		mov b, R3
		SUM_AB			//Sum R3 + (R1 + R2), store in A
		mov R4, a		//Total sum in A stored in R4
		pop PSW
		pop 0F0h		//Restore registers
		pop 0E0h
		ret

End