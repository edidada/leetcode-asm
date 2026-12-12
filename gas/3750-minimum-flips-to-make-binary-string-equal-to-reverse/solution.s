# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3750. Minimum Flips to Make Binary String Equal to Reverse
    # int minimumFlips(int n)
    #
    .bss
bb0:
    .zero 64 * 1
    .text
    .globl minimumFlips
minimumFlips:
    pushq %rbx
    leaq bb0(%rip), %rsi
    movl %edi, %eax
    xorl %ecx, %ecx
.LminimumFlipsdv:
    movl %eax, %edx
    andl $1, %edx
    addl $48, %edx
    movb %dl, (%rsi,%rcx,1)
    shrl $1, %eax
    incl %ecx
    testl %eax, %eax
    jnz .LminimumFlipsdv
    xorl %ebx, %ebx
    xorl %edx, %edx
.LminimumFlipsl:
    cmpl %ecx, %edx
    jge .LminimumFlipsd
    movl %ecx, %eax
    decl %eax
    subl %edx, %eax
    movslq %eax, %rax
    movslq %edx, %r8
    movb (%rsi,%rax,1), %r9b
    cmpb (%rsi,%r8,1), %r9b
    je .LminimumFlipsn
    incl %ebx
.LminimumFlipsn:
    incl %edx
    jmp .LminimumFlipsl
.LminimumFlipsd:
    movl %ebx, %eax
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

