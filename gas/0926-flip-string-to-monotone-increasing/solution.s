# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 926. Flip String to Monotone Increasing
    # int minFlipsMonoIncr(char* s)
    #
    # 扫描时 flips 记录“把已见 0 全翻成 1”的花费，ones 记录已见 1 的个数；
    # 每步 flips = min(flips, ones) 即为最优前缀代价。
    .text
    .globl minFlipsMonoIncr
minFlipsMonoIncr:
    xorl %r8d, %r8d  # flips
    xorl %r9d, %r9d  # ones
    xorl %ecx, %ecx
.LminFlipsMonoIncrloop:
    movzbl (%rdi,%rcx,1), %eax
    testl %eax, %eax
    jz .LminFlipsMonoIncrdone
    cmpl $49, %eax
    jne .LminFlipsMonoIncrzero
    incl %r9d
    jmp .LminFlipsMonoIncrupd
.LminFlipsMonoIncrzero:
    incl %r8d
.LminFlipsMonoIncrupd:
    cmpl %r8d, %r9d
    jge .LminFlipsMonoIncrn
    movl %r9d, %r8d
.LminFlipsMonoIncrn:
    incl %ecx
    jmp .LminFlipsMonoIncrloop
.LminFlipsMonoIncrdone:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

