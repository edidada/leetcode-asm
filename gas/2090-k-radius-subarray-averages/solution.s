# LeetCode 2090. K Radius Subarray Averages
# int *getAverages(int *nums, int numsSize, int k, int *returnSize)
# 固定长度 2k+1 的窗口滑动求和；窗口不完整的下标置 -1。
# 窗口和用 64 位保存，除法向零截断。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, rcx = returnSize

    .text
    .globl  getAverages
    .type   getAverages, @function
getAverages:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12

    movl    %esi, %ebx              # n
    movl    %edx, %ebp              # k
    leaq    averages_buffer(%rip), %r12
    movl    %esi, (%rcx)            # *returnSize = n

    xorl    %ecx, %ecx
.Lga_fill:
    cmpl    %ebx, %ecx
    jge     .Lga_filled
    movl    $-1, (%r12,%rcx,4)
    incl    %ecx
    jmp     .Lga_fill
.Lga_filled:
    leaq    1(%rbp,%rbp), %r9       # window = 2k + 1
    cmpq    %r9, %rbx
    jl      .Lga_done               # 窗口比数组还长

    # 初始窗口 nums[0 .. 2k]
    xorl    %r11d, %r11d            # 64 位窗口和
    xorl    %ecx, %ecx
.Lga_sum_first:
    cmpl    %ebp, %ecx
    jg      .Lga_sum_second
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r11
    incl    %ecx
    jmp     .Lga_sum_first
.Lga_sum_second:
    leal    1(%rbp), %ecx
.Lga_sum_rest:
    cmpq    %r9, %rcx
    jge     .Lga_sum_ready
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r11
    incl    %ecx
    jmp     .Lga_sum_rest
.Lga_sum_ready:
    movq    %rbp, %r10              # center i = k
.Lga_loop:
    leaq    (%r10,%rbp), %rax       # i + k
    cmpq    %rbx, %rax
    jge     .Lga_done
    movq    %r11, %rax
    cqto
    idivq   %r9
    movl    %eax, (%r12,%r10,4)

    # 窗口右移：减去 nums[i-k]，加上 nums[i+k+1]
    movq    %r10, %rdx
    subq    %rbp, %rdx
    movslq  (%rdi,%rdx,4), %rax
    subq    %rax, %r11
    leaq    1(%r10,%rbp), %rdx
    cmpq    %rbx, %rdx
    jge     .Lga_no_add
    movslq  (%rdi,%rdx,4), %rax
    addq    %rax, %r11
.Lga_no_add:
    incq    %r10
    jmp     .Lga_loop

.Lga_done:
    movq    %r12, %rax
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   getAverages, .-getAverages

    .bss
    .align  4
averages_buffer:
    .zero   400020

    .section .note.GNU-stack,"",@progbits