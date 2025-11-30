variable_x EQU 12d

Org 0h
			mov a, #variable_x
			anl a, #0Fh
			mov dptr, #twentyLogX
			movc a, @a+dptr
			sjmp $
twentyLogX: db 0FFh, 00h, 06h, 0Ah, 0Ch, 0Eh, 10h, 11h, 12h, 13h, 14h, 15h, 16h, 16h, 17h, 18h
End