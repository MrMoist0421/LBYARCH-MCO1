.macro PRINT_FLOAT(%f)
	fmv.s fa0, %f
	li a7, 2
	ecall
.end_macro 
.macro GET_FLOAT
	li a7, 6
	ecall
.end_macro
.macro PRINT_HEX(%x)
	add a0, %x, x0
	li a7, 34
	ecall
.end_macro
.macro PRINT_DEC(%x)
	add a0, %x, x0
	li a7, 1
	ecall
.end_macro
.macro NEWLINE 
	li a0, 10
	li a7, 11
	ecall
.end_macro
.macro GET_DEC
	li a7, 5
	ecall
.end_macro
.macro PRINT_CHAR(%x)
	li a0, %x
	li a7, 11
	ecall
.end_macro
.macro PRINT_STRING(%x)
	la a0, %x
	li a7, 4
	ecall
.end_macro



