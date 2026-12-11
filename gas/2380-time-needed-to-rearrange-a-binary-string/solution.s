# LeetCode 2380. Time Needed to Rearrange a Binary String
# int secondsToRemoveOccurrences(char *s)
# 扫描字符串，记录已经见过的 0 的个数 zeros。
# 每遇到一个前面存在 0 的 '1'，它需要向左越过这些 0：
# 该 1 的完成时间至少是 zeros，且相邻的 1 之间还要错开一秒，
# 因此 seconds = max(seconds + 1, zeros)。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  secondsToRemoveOccurrences
    .type   secondsToRemoveOccurrences, @function
secondsToRemoveOccurrences:
    xorl    %eax, %eax              # seconds
    xorl    %ecx, %ecx              # zeros seen
    xorl    %edx, %edx              # index
.Lst_loop:
    movzbl  (%rdi,%rdx), %r8d
    testb   %r8b, %r8b
    jz      .Lst_done
    cmpb    $48, %r8b               # '0'
    jne     .Lst_one
    incl    %ecx
    jmp     .Lst_next
.Lst_one:
    testl   %ecx, %ecx
    jz      .Lst_next
    incl    %eax
    cmpl    %ecx, %eax
    jge     .Lst_next
    movl    %ecx, %eax
.Lst_next:
    incl    %edx
    jmp     .Lst_loop
.Lst_done:
    ret
    .size   secondsToRemoveOccurrences, .-secondsToRemoveOccurrences

    .section .note.GNU-stack,"",@progbits