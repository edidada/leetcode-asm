# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3723. Largest Good Integer
    # char *largestGoodInteger(int num, int sum)
    # 平方和随数字集中而增大，因此尽可能填 9；余数紧随其后，其余补 0，所得数同时满足位数与最大要求。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
lg_out:
    .zero 200002 * 1
    .text
    .globl largestGoodInteger
largestGoodInteger:
    leaq lg_out(%rip), %r8
    movl %edi, %ecx
    imull $9, %ecx, %ecx
    cmpl %esi, %ecx
    jl .LlargestGoodIntegerimpossible
    movl %esi, %eax
    movl $9, %ecx
    xorl %edx, %edx
    divl %ecx
    movl %eax, %r9d
    movl %edx, %r10d
    xorl %ecx, %ecx
.LlargestGoodIntegerfill9:
    cmpl %r9d, %ecx
    jge .LlargestGoodIntegerrem
    movb $57, (%r8,%rcx,1)
    incl %ecx
    jmp .LlargestGoodIntegerfill9
.LlargestGoodIntegerrem:
    cmpl $0, %r10d
    je .LlargestGoodIntegerzeros
    movl %r10d, %eax
    addl $48, %eax
    movb %al, (%r8,%rcx,1)
    incl %ecx
.LlargestGoodIntegerzeros:
    cmpl %edi, %ecx
    jge .LlargestGoodIntegerdone
    movb $48, (%r8,%rcx,1)
    incl %ecx
    jmp .LlargestGoodIntegerzeros
.LlargestGoodIntegerdone:
    movb $0, (%r8,%rcx,1)
    movq %r8, %rax
    ret
.LlargestGoodIntegerimpossible:
    movb $0, (%r8)
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

