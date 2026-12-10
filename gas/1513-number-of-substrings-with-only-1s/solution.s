# LeetCode 1513. Number of Substrings With Only 1s
# int numSub(char *s)
# 统计每段连续 1 的长度 L，该段贡献 L*(L+1)/2 个子串；最后对 1e9+7 取模。
#
# System V AMD64 ABI: rdi = s

    .text
    .globl  numSub
    .type   numSub, @function
numSub:
    xorl    %eax, %eax              # 64 位累计答案
    xorl    %ecx, %ecx              # 下标
    xorl    %r8d, %r8d              # 当前连续 1 的长度
.Lns_loop:
    movb    (%rdi,%rcx), %dl
    testb   %dl, %dl
    jz      .Lns_flush_end
    cmpb    $49, %dl                # '1'
    jne     .Lns_flush
    incl    %r8d
    incl    %ecx
    jmp     .Lns_loop

.Lns_flush:
    testl   %r8d, %r8d
    jz      .Lns_flush_next
    movq    %r8, %r9
    incq    %r9
    imulq   %r8, %r9
    shrq    $1, %r9
    addq    %r9, %rax
.Lns_flush_next:
    xorl    %r8d, %r8d
    incl    %ecx
    jmp     .Lns_loop

.Lns_flush_end:
    testl   %r8d, %r8d
    jz      .Lns_finish
    movq    %r8, %r9
    incq    %r9
    imulq   %r8, %r9
    shrq    $1, %r9
    addq    %r9, %rax
.Lns_finish:
    movq    $1000000007, %rcx
    xorl    %edx, %edx
    divq    %rcx
    movl    %edx, %eax
    ret
    .size   numSub, .-numSub

    .section .note.GNU-stack,"",@progbits