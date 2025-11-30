Org 0h
			acall AtoASCII
			sjmp $
;-------------------------------------------------------------------------
;subroutine AtoASCII
;Converts hex number in ACC into nibble-associated ascii characters
;inputs: ACC holds a predetermined value, abuses the stack
;outputs: R3 holds the high nibble conversion & R2 holds the low nibble conversion
;destroys: nothing
;-------------------------------------------------------------------------
AtoASCII:
			push 0E0h				//Preserves ACC
			anl a, #0Fh				//Clears high nibble
			mov dptr, #ascii		//Fetches low nibble ascii
			movc a, @a+dptr
			mov R2, a				//Stores in R2
			pop 0E0h				//Restore ACC
			push 0E0h				//Preserve ACC again
			anl a, #0F0h			//Clears low nibble
			swap a					//Swap high nibble into low nibble so dptr is correct
			mov dptr, #ascii		//Fetches high nibble ascii
			movc a, @a+dptr
			mov R3, a				//Stores in R3
			pop 0E0h				//Restore ACC again
			ret
ascii:		db '0123456789ABCDEF'
End