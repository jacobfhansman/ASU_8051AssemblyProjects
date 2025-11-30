;NAND EASY8051 Board
		but1 BIT 0A0h
		but2 BIT 0A1h
		LED BIT 80h
org 0h
		setb but1
		setb but2
		setb LED
main:	mov c, but1
		anl c, but2
		cpl c
		mov LED, c
		sjmp main
end