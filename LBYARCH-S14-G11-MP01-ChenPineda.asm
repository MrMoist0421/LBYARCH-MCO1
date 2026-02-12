.include "macros.asm"
.globl main
.data
one: .byte 0x01
four: .byte 0x04
arr: .float 0
.text
main:
	la  t2, one
	lb x9, (t2)
	la t4, four
	lb x8, (t4)
	la t1, arr
	
	GET_FLOAT
	fmv.s f1, fa0
	fcvt.w.s x1, f1
	GET_FLOAT
	fmv.s f2, fa0
	fcvt.w.s x2, f2

	mul x3, x1, x2
	add x4, x0, x0
	

	
	bgt x3, x0, matrix
	li a7, 10
	ecall

#matrix and transpose can now loop
#next up is change to nested loops for rows and columns
matrix: 
	add x4, x4,x9
	GET_FLOAT
	fmv.s f3, fa0
	fsw f3, 4(t1)
	add t1, t1, x8
	bge x4,x3,reset
	j matrix
reset:
	add x4, x0, x0
	mul x5, x8, x3
	sub t1, t1, x5
	j transpose
transpose: 
	add x4, x4, x9
	
	flw f4, 4(t1)
	PRINT_FLOAT(f4)
	PRINT_CHAR(' ')
	addi t1, t1, 8
	bge x4, x1, nextrow
	blt x4, x3, transpose
	li a7, 10
	ecall
nextrow:
	NEWLINE
	add x7, x8, x8
	add x4, x0, x0
	mul x5, x7, x1
	sub t1, t1, x5
	add t1, t1, x8
	sub x2, x2, x9
	bgt x2, x0, transpose