# LeetCode 2239. Find Closest Number to Zero
# int findClosestNumber(int *nums, int numsSize)
# 找绝对值最小的数；绝对值相同时取较大的数（正数优先）。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  findClosestNumber
    .type   findClosestNumber, @function
findClosestNumber:
    movl    (%rdi), %eax            # best = nums[0]
    movl    $1, %ecx

.Lfc_loop:
    cmpl    %esi, %ecx
    jge     .Lfc_done
    movl    (%rdi,%rcx,4), %edx

    movl    %eax, %r8d              # |best|
    testl   %r8d, %r8d
    jns     .Lfc_best_abs_ok
    negl    %r8d
.Lfc_best_abs_ok:
    movl    %edx, %r9d              # |x|
    testl   %r9d, %r9d
    jns     .Lfc_x_abs_ok
    negl    %r9d
.Lfc_x_abs_ok:
    cmpl    %r8d, %r9d
    jl      .Lfc_take
    jg      .Lfc_next
    cmpl    %eax, %edx              # 绝对值相同，取较大值
    jle     .Lfc_next
.Lfc_take:
    movl    %edx, %eax
.Lfc_next:
    incl    %ecx
    jmp     .Lfc_loop

.Lfc_done:
    ret
    .size   findClosestNumber, .-findClosestNumber

    .section .note.GNU-stack,"",@progbits