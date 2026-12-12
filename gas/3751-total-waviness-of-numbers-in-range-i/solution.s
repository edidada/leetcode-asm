# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3751. Total Waviness of Numbers in Range I
    # int totalWaviness(int num1, int num2)
    #
    .bss
wg:
    .zero 32 * 1
    .text
    .globl totalWaviness
totalWaviness:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    movl %edi, %r12d
    movl %esi, %r13d
    xorl %ebx, %ebx
.LtotalWavinessnum:
    cmpl %r13d, %r12d
    jg .LtotalWavinessnumd
    leaq wg(%rip), %rsi
    movl %r12d, %eax
    movl $10, %r8d
    xorl %ecx, %ecx
.LtotalWavinessdv:
    xorl %edx, %edx
    divl %r8d
    movb %dl, (%rsi,%rcx,1)
    incl %ecx
    testl %eax, %eax
    jnz .LtotalWavinessdv
    cmpl $3, %ecx
    jl .LtotalWavinessnn
    movl $1, %edx
.LtotalWavinessdg:
    movl %ecx, %eax
    decl %eax
    cmpl %eax, %edx
    jge .LtotalWavinessnn
    movslq %edx, %rax
    movzbl (%rsi,%rax,1), %r9d
    movl %edx, %eax
    decl %eax
    movslq %eax, %rax
    movzbl (%rsi,%rax,1), %r10d
    leal 1(%edx), %eax
    movslq %eax, %rax
    movzbl (%rsi,%rax,1), %r11d
    cmpl %r10d, %r9d
    jle .LtotalWavinessva
    cmpl %r11d, %r9d
    jle .LtotalWavinessva
    incl %ebx
    jmp .LtotalWavinessnn2
.LtotalWavinessva:
    cmpl %r10d, %r9d
    jge .LtotalWavinessnn2
    cmpl %r11d, %r9d
    jge .LtotalWavinessnn2
    incl %ebx
.LtotalWavinessnn2:
    incl %edx
    jmp .LtotalWavinessdg
.LtotalWavinessnn:
    incl %r12d
    jmp .LtotalWavinessnum
.LtotalWavinessnumd:
    movl %ebx, %eax
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

