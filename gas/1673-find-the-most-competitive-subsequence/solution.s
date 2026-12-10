# LeetCode 1673. Find the Most Competitive Subsequence
# int *mostCompetitive(int *nums, int numsSize, int k, int *returnSize)
# 单调栈：当栈顶元素大于当前元素，且弹出后仍有足够元素凑满 k 个时弹出。
# 最终取栈中前 k 个元素。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

    .text
    .globl  mostCompetitive
    .type   mostCompetitive, @function
mostCompetitive:
    leaq    competitive_buf(%rip), %r8
    movl    %edx, %r10d             # k
    movq    %rcx, %r11              # returnSize
    xorl    %r9d, %r9d              # 栈大小
    xorl    %ecx, %ecx              # i

.Lmc_loop:
    cmpl    %esi, %ecx
    jge     .Lmc_done
    movl    (%rdi,%rcx,4), %edx

.Lmc_while:
    testl   %r9d, %r9d
    je      .Lmc_push
    movl    -4(%r8,%r9,4), %eax
    cmpl    %edx, %eax
    jle     .Lmc_push

    # 弹出后还能否凑满 k 个： (top-1) + (n-i) >= k
    movl    %esi, %eax
    subl    %ecx, %eax
    addl    %r9d, %eax
    decl    %eax
    cmpl    %r10d, %eax
    jl      .Lmc_push
    decl    %r9d
    jmp     .Lmc_while

.Lmc_push:
    movl    %edx, (%r8,%r9,4)
    incl    %r9d
    incl    %ecx
    jmp     .Lmc_loop

.Lmc_done:
    movl    %r10d, (%r11)
    movq    %r8, %rax
    ret
    .size   mostCompetitive, .-mostCompetitive

    .bss
    .align  4
competitive_buf:
    .zero   400000

    .section .note.GNU-stack,"",@progbits