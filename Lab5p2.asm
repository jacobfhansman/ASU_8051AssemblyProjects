			but1 BIT P2.0
			but2 BIT P2.1
			but3 BIT P2.2
			but4 BIT P2.3
			dis0 BIT P1.0
			dis1 BIT P1.1
			dis2 BIT P1.2
			dis3 BIT p1.3
Org 0h
			setb but1
			setb but2
			setb but3
			setb but4
			setb dis3
			clr dis0
			clr dis1
			clr dis2
disp:		mov a, P2				//P2 input saved
			cpl A					//complement ACC to account for active low buttons
			anl A,#0Fh
			mov dptr, #sevsegCode
			movc a, @a+dptr
			cpl A					//complement ACC to account for active low seven segment display
			mov P0, a				//fetched code into P0 for output
			clr A					//clear stored code
			sjmp disp				//look for a new input
sevsegCode:	db 3Fh, 06h, 5Bh, 4Fh, 66h, 6Dh, 7Dh, 07h, 7Fh, 6Fh, 77h, 7Ch, 39h, 5Eh, 79h, 71h
end