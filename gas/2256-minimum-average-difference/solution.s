# LeetCode 2256. Minimum Average Difference
# int minimumAverageDifference(int *nums, int numsSize)
# 求前缀和，对每个下标 i 计算 左平均值 = prefix[i+1]/(i+1) 与
# 右平均值 = (total-prefix[i+1])/(n-i-1)（i 为最后一个时为 0），
# 取绝对差最小且下标最小的位置。所有和用 64 位。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  minimumAverageDifference
    .type   minimumAverageDifference, @function
minimumAverageDifference:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movl    %esi, %ebx              # n
    xorl    %r8d, %r8d              # total
    xorl    %ecx, %ecx
.Lmad_sum:
    cmpl    %ebx, %ecx
    jge     .Lmad_sum_done
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r8
    incl    %ecx
    jmp     .Lmad_sum

.Lmad_sum_done:
    movq    $-1, %r10               # 最小差
    xorl    %r11d, %r11d            # 最小差下标
    xorl    %r9d, %r9d              # 前缀和
    xorl    %ebp, %ebp              # i
.Lmad_loop:
    cmpl    %ebx, %ebp
    jge     .Lmad_done
    movslq  (%rdi,%rbp,4), %rax
    addq    %rax, %r9

    # left = prefix / (i + 1)
    movq    %r9, %rax
    xorl    %edx, %edx
    leaq    1(%rbp), %r12
    divq    %r12
    movq    %rax, %r13              # left

    # right = (total - prefix) / (n - i - 1)，最后一个元素为 0
    movq    %r8, %rax
    subq    %r9, %rax
    movq    %rbx, %r12
    subq    %rbp, %r12
    decq    %r12
    testq   %r12, %r12
    jz      .Lmad_right_zero
    xorl    %edx, %edx
    divq    %r12
    movq    %rax, %r14
    jmp     .Lmad_have_right
.Lmad_right_zero:
    xorl    %r14d, %r14d
.Lmad_have_right:
    movq    %r13, %rax
    subq    %r14, %rax
    movq    %rax, %rdx
    negq    %rdx
    cmpq    $0, %rax
    cmovlq  %rdx, %rax
    cmpq    %r10, %rax
    jae     .Lmad_next
    movq    %rax, %r10
    movq    %rbp, %r11
.Lmad_next:
    incl    %ebp
    jmp     .Lmad_loop

.Lmad_done:
    movl    %r11d, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimumAverageDifference, .-minimumAverageDifference

    .section .note.GNU-stack,"",@progbits