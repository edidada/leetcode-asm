# LeetCode 1785. Minimum Elements to Add to Form a Given Sum
# int minElements(int *nums, int numsSize, int limit, int goal)
# 当前和为 sum，需要补上 |goal - sum|。每个新元素绝对值不超过 limit，
# 因此答案是 ceil(|goal - sum| / limit)。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = limit, ecx = goal

    .text
    .globl  minElements
    .type   minElements, @function
minElements:
    movslq  %ecx, %r8               # goal
    xorl    %eax, %eax              # sum
    xorl    %r9d, %r9d
.Lme_sum:
    cmpl    %esi, %r9d
    jge     .Lme_sum_done
    movslq  (%rdi,%r9,4), %r10
    addq    %r10, %rax
    incl    %r9d
    jmp     .Lme_sum

.Lme_sum_done:
    subq    %rax, %r8               # goal - sum
    movq    %r8, %rax
    sarq    $63, %rax
    xorq    %rax, %r8
    subq    %rax, %r8               # |goal - sum|

    movslq  %edx, %r9               # limit
    movq    %r8, %rax
    addq    %r9, %rax
    decq    %rax                    # diff + limit - 1
    xorl    %edx, %edx
    divq    %r9
    ret
    .size   minElements, .-minElements

    .section .note.GNU-stack,"",@progbits