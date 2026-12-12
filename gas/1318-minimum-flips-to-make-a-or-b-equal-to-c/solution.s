# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1318. Minimum Flips to Make a OR b Equal to c
    # int minFlips(int a, int b, int c)
    #
    # 逐位判定：c 的该位为 0 时需要把 a、b 该位的 1 全部翻掉；
    # c 的该位为 1 时，a、b 该位都为 0 才需要翻 1 次。
    .text
    .globl minFlips
minFlips:
    xorl %ecx, %ecx
    xorl %r8d, %r8d
.LminFlipslp:
    cmpl $32, %ecx
    jge .LminFlipsdone
    movl %edi, %r9d
    andl $1, %r9d
    movl %esi, %r10d
    andl $1, %r10d
    movl %edx, %r11d
    andl $1, %r11d
    testl %r11d, %r11d
    jnz .LminFlipscone
    addl %r9d, %r8d
    addl %r10d, %r8d
    jmp .LminFlipsnx
.LminFlipscone:
    movl %r9d, %eax
    orl %r10d, %eax
    jnz .LminFlipsnx
    incl %r8d
.LminFlipsnx:
    shrl $1, %edi
    shrl $1, %esi
    shrl $1, %edx
    incl %ecx
    jmp .LminFlipslp
.LminFlipsdone:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

