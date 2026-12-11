# LeetCode 2358. Maximum Number of Groups Entering a Competition
# int maximumGroups(int *grades, int gradesSize)
# 排序后按 1, 2, 3, ... 的人数分组即可同时满足人数严格递增、
# 总分严格递增（组内元素都大于前一组）。因此答案就是最大的 k，
# 使 1 + 2 + ... + k <= n。grades 本身不需要使用。
#
# System V AMD64 ABI: rdi = grades, esi = gradesSize, 返回值 eax

    .text
    .globl  maximumGroups
    .type   maximumGroups, @function
maximumGroups:
    xorl    %eax, %eax              # groups
    xorl    %ecx, %ecx              # used students
.Lmg_loop:
    leal    1(%rax), %edx           # 下一组的人数
    addl    %edx, %ecx
    cmpl    %esi, %ecx
    jg      .Lmg_done
    incl    %eax
    jmp     .Lmg_loop
.Lmg_done:
    ret
    .size   maximumGroups, .-maximumGroups

    .section .note.GNU-stack,"",@progbits