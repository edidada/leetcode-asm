# LeetCode 1953. Maximum Number of Weeks for Which You Can Work
# long long numberOfWeeks(int *milestones, int milestonesSize)
# 设总和为 total、最大值为 mx。若 mx 大于 (total - mx) + 1，则最多的
# 项目无法被完全间隔开，答案为 2 * (total - mx) + 1；否则可以全部完成。
#
# System V AMD64 ABI: rdi = milestones, esi = milestonesSize, 返回值 rax

    .text
    .globl  numberOfWeeks
    .type   numberOfWeeks, @function
numberOfWeeks:
    xorl    %r8d, %r8d              # total
    xorl    %r9d, %r9d              # max
    xorl    %ecx, %ecx
.Lnw_loop:
    cmpl    %esi, %ecx
    jge     .Lnw_calc
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r8
    cmpq    %r9, %rax
    jle     .Lnw_next
    movq    %rax, %r9
.Lnw_next:
    incl    %ecx
    jmp     .Lnw_loop

.Lnw_calc:
    movq    %r8, %rax
    subq    %r9, %rax               # rest = total - max
    leaq    1(%rax), %rcx
    cmpq    %rcx, %r9
    jle     .Lnw_total
    leaq    1(%rax,%rax), %rax
    ret
.Lnw_total:
    movq    %r8, %rax
    ret
    .size   numberOfWeeks, .-numberOfWeeks

    .section .note.GNU-stack,"",@progbits