# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3723. Maximize Sum of Squares of Digits
    # char* maxSumOfSquares(int num, int sum)
    #
    .bss
ob3:
    .zero 512 * 1
    .text
    .globl maxSumOfSquares
maxSumOfSquares:
    pushq %rbx
    pushq %rbp
    pushq %r12
    movl %edi, %r12d
    movl %esi, %r8d
    leaq ob3(%rip), %rdi
    movb $0, (%rdi)
    testl %r8d, %r8d
    jle .LmaxSumOfSquaresempty
    movl %r8d, %eax
    xorl %edx, %edx
    movl $9, %ecx
    divl %ecx
    movl %eax, %ebx
    movl %edx, %ebp
    cmpl %r12d, %ebx
    jg .LmaxSumOfSquaresempty
    cmpl %r12d, %ebx
    jne .LmaxSumOfSquaresbuild
    testl %ebp, %ebp
    jnz .LmaxSumOfSquaresempty
.LmaxSumOfSquaresbuild:
    xorl %ecx, %ecx
.LmaxSumOfSquaresl:
    cmpl %r12d, %ecx
    jge .LmaxSumOfSquaresld
    cmpl %ebx, %ecx
    jl .LmaxSumOfSquaresnine
    jne .LmaxSumOfSquareszero
    movl %ebp, %eax
    addl $48, %eax
    movb %al, (%rdi,%rcx,1)
    jmp .LmaxSumOfSquaresn
.LmaxSumOfSquaresnine:
    movb $57, (%rdi,%rcx,1)
    jmp .LmaxSumOfSquaresn
.LmaxSumOfSquareszero:
    movb $48, (%rdi,%rcx,1)
.LmaxSumOfSquaresn:
    incl %ecx
    jmp .LmaxSumOfSquaresl
.LmaxSumOfSquaresld:
    movb $0, (%rdi,%rcx,1)
.LmaxSumOfSquaresempty:
    leaq ob3(%rip), %rax
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

