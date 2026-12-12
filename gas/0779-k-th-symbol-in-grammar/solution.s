# LeetCode 779. K-th Symbol in Grammar
# int kthGrammar(int n, int k)
#
# 第 n 行第 k 个（k 从 1 开始）等于 popcount(k-1) 的奇偶性。
#
# System V AMD64 ABI: edi = n, esi = k, 返回值 eax

    .text
    .globl  kthGrammar
    .type   kthGrammar, @function
kthGrammar:
    leal    -1(%rsi), %eax
    xorl    %ecx, %ecx
.Lkg_cnt:
    testl   %eax, %eax
    jz      .Lkg_done
    movl    %eax, %edx
    andl    $1, %edx
    addl    %edx, %ecx
    shrl    $1, %eax
    jmp     .Lkg_cnt
.Lkg_done:
    andl    $1, %ecx
    movl    %ecx, %eax
    ret
    .size   kthGrammar, .-kthGrammar

    .section .note.GNU-stack,"",@progbits
