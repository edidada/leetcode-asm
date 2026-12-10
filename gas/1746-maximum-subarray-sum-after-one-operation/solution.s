# LeetCode 1746. Maximum Subarray Sum After One Operation
# int maxSumAfterOperation(int *nums, int numsSize)
# 动态规划：
#   dp0 = 当前子数组还没使用平方操作的最大和；
#   dp1 = 当前子数组已经使用平方操作的最大和。
# 每个元素可以接在前一段后面，也可以从当前元素重新开始；
# dp1 还可以选择在当前位置使用平方操作。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maxSumAfterOperation
    .type   maxSumAfterOperation, @function
maxSumAfterOperation:
    pushq   %rbx

    movabsq $0xC000000000000000, %rax
    movq    %rax, %r9               # dp1 = -inf
    movq    %rax, %r10              # 答案 = -inf
    xorl    %r8d, %r8d              # dp0 = 0
    xorl    %ecx, %ecx
.Lmo_loop:
    cmpl    %esi, %ecx
    jge     .Lmo_done
    movslq  (%rdi,%rcx,4), %rax

    # new0 = max(dp0 + x, x)
    leaq    (%r8,%rax), %rdx
    cmpq    %rax, %rdx
    jge     .Lmo_n0_done
    movq    %rax, %rdx
.Lmo_n0_done:
    movq    %rdx, %r11              # 保存 new0

    movq    %rax, %rdx
    imulq   %rax, %rdx              # x * x

    # new1 = max(dp1 + x, dp0 + x*x, x*x)
    movq    %r9, %rbx
    addq    %rax, %rbx
    cmpq    %rdx, %rbx
    jge     .Lmo_c1_done
    movq    %rdx, %rbx
.Lmo_c1_done:
    addq    %r8, %rdx
    cmpq    %rdx, %rbx
    jge     .Lmo_n1_done
    movq    %rdx, %rbx
.Lmo_n1_done:
    movq    %rbx, %r9
    movq    %r11, %r8

    cmpq    %r10, %rbx
    jle     .Lmo_next
    movq    %rbx, %r10
.Lmo_next:
    incl    %ecx
    jmp     .Lmo_loop

.Lmo_done:
    movl    %r10d, %eax
    popq    %rbx
    ret
    .size   maxSumAfterOperation, .-maxSumAfterOperation

    .section .note.GNU-stack,"",@progbits