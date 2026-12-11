# LeetCode 2315. Count Asterisks
# int countAsterisks(char *s)
# 遍历字符串，统计不在竖线 | 对之间的星号数量。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  countAsterisks
    .type   countAsterisks, @function
countAsterisks:
    xorl    %eax, %eax              # result
    xorl    %ecx, %ecx              # 0 = 竖线外, 1 = 竖线内

.Lca_loop:
    movzbl  (%rdi), %edx
    testb   %dl, %dl
    jz      .Lca_done
    cmpb    $124, %dl               # '|'
    je      .Lca_toggle
    testl   %ecx, %ecx
    jnz     .Lca_next
    cmpb    $42, %dl                # '*'
    jne     .Lca_next
    incl    %eax
    jmp     .Lca_next

.Lca_toggle:
    xorl    $1, %ecx

.Lca_next:
    incq    %rdi
    jmp     .Lca_loop

.Lca_done:
    ret
    .size   countAsterisks, .-countAsterisks

    .section .note.GNU-stack,"",@progbits