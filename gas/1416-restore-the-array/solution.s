# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1416. Restore The Array
    # int numberOfArrays(char* s, int k)
    #
    # dp[i] = 前 i 个字符的拆分方案数。从 i 往后扩展数字，超过 k 就停。
    .bss
    .balign 16
dp16:
    .zero 100005 * 4
    .text
    .globl numberOfArrays
numberOfArrays:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    xorl %r13d, %r13d
.LnumberOfArrayssl:
    cmpb $0, (%rbx,%r13,1)
    je .LnumberOfArrayssld
    incl %r13d
    jmp .LnumberOfArrayssl
.LnumberOfArrayssld:
    leaq dp16(%rip), %rdi
    movl $100005, %ecx
    xorl %eax, %eax
    rep stosl
    movl $1, dp16(%rip)
    leaq dp16(%rip), %r8
    movq $1000000007, %r14
    xorl %ecx, %ecx
.LnumberOfArraysol:
    cmpl %r13d, %ecx
    jge .LnumberOfArraysfin
    movslq %ecx, %rax
    cmpb $48, (%rbx,%rax,1)
    je .LnumberOfArraysnx
    movslq (%r8,%rcx,4), %r9
    testq %r9, %r9
    jz .LnumberOfArraysnx
    xorq %r10, %r10
    movl %ecx, %r11d
.LnumberOfArraysil:
    cmpl %r13d, %r11d
    jge .LnumberOfArraysnx
    movslq %r11d, %rax
    movzbl (%rbx,%rax,1), %eax
    subl $48, %eax
    imulq $10, %r10, %r10
    addq %rax, %r10
    cmpq %r12, %r10
    jg .LnumberOfArraysnx
    leal 1(%r11), %eax
    movslq %eax, %rax
    movslq (%r8,%rax,4), %rdx
    addq %r9, %rdx
    cmpq %r14, %rdx
    jl .LnumberOfArraysst
    subq %r14, %rdx
.LnumberOfArraysst:
    movl %edx, (%r8,%rax,4)
    incl %r11d
    jmp .LnumberOfArraysil
.LnumberOfArraysnx:
    incl %ecx
    jmp .LnumberOfArraysol
.LnumberOfArraysfin:
    movslq %r13d, %rax
    movl (%r8,%rax,4), %eax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

