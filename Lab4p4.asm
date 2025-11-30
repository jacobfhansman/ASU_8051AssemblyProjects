XH DATA 30h
XL DATA 31h
YH DATA 32h
YL DATA 33h
ZH DATA 34h
ZL DATA 35h
Org 0h
					mov XH, #11h
					mov XL, #0C8h
					mov YH, #22h
					mov YL, #59h
					mov ZH, #00h
					mov ZL, #00h
					acall Unsigned16bitAdd
					sjmp $
;-------------------------------------------------------------------------------------------------
;subroutine Unsigned16bitAdd
;Adds 2 unsigned 16 bit numbers
;inputs: assigned variables XH, XL, YH, YL hold the 2 bytes of each unsigned number for X+Y=Z
;output: assigned variables ZH and ZL hold the two bytes of the summed result
;destroys: nothing
;-------------------------------------------------------------------------------------------------
Unsigned16bitAdd:
					push 0E0h
					push PSW
					mov a, XL
					add a, YL
					mov ZL, a			//Low byte sum, carry is in c if applicable
					mov a, XH
					addc a, YH			//High byte sum plus carry if it's there
					mov ZH, a
					pop PSW
					pop 0E0h
					ret
End