				dis0 BIT P1.0
				dis1 BIT P1.1
				dis2 BIT P1.2
				dis3 BIT P1.3
				but1 BIT P2.0
Org 0h
				setb but1
				setb dis3
				clr dis0
				clr dis1
				clr dis2
				clr A
				mov P0, #0C0h
wait_press:		jb but1, release_wait
				sjmp wait_press
release_wait:	jnb but1, display
				sjmp release_wait
display:		inc A
				push ACC
				mov dptr, #sevsegCode
				movc a, @a+dptr
				cpl A
				mov P0, A
				pop ACC
				cjne A, #10h, wait_press
				clr A
				mov P0, #0C0h
				sjmp wait_press
sevsegCode:	db 3Fh, 06h, 5Bh, 4Fh, 66h, 6Dh, 7Dh, 07h, 7Fh, 6Fh, 77h, 7Ch, 39h, 5Eh, 79h, 71h
End