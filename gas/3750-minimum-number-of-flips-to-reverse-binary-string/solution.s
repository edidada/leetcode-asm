# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3750. Minimum Number of Flips to Reverse Binary String
    # int minFlips(int n)
    # 把二进制位取出后，逐对比较首尾位，每一对不相同的位两侧都需要各翻转一次。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
fl_bits:
    .zero 64 * 4
    .text
    .globl minFlips
minFlips:
    leaq fl_bits(%rip), %r8
    movl %edi, %eax
    xorl %ecx, %ecx
    movl $2, %r9d
.LminFlipsextract:
    testl %eax, %eax
    jz .LminFlipsextract_done
    xorl %edx, %edx
    divl %r9d
    movl %edx, (%r8,%rcx,4)
    incl %ecx
    jmp .LminFlipsextract
.LminFlipsextract_done:
    movl %ecx, %r10d
    xorl %eax, %eax
    xorl %edx, %edx
.LminFlipsloop:
    movl %r10d, %r11d
    shrl $1, %r11d
    cmpl %r11d, %edx
    jge .LminFlipsdone
    movl %r10d, %ecx
    decl %ecx
    subl %edx, %ecx
    movl (%r8,%rdx,4), %r9d
    cmpl (%r8,%rcx,4), %r9d
    je .LminFlipsnext
    addl $2, %eax
.LminFlipsnext:
    incl %edx
    jmp .LminFlipsloop
.LminFlipsdone:
    ret
    .section .note.GNU-stack,"",@progbits

