# LeetCode 2576. Find the Maximum Number of Marked Indices
# int maxNumOfMarkedIndices(int *nums, int numsSize)
# 排序后把数组分成左右两半，用双指针配对：i 从前半部分出发，j 从 n/2 出发，
# 若 2 * nums[i] <= nums[j] 则配成一对（标记 2 个下标），否则 j 后移。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maxNumOfMarkedIndices
    .type   maxNumOfMarkedIndices, @function
maxNumOfMarkedIndices:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lhs32_sort

    movl    %r13d, %r14d
    sarl    $1, %r14d               # j 从 n/2 开始
    xorl    %ebx, %ebx              # i = 0
    xorl    %r15d, %r15d            # 已标记个数
.Lmm_loop:
    cmpl    %r13d, %r14d
    jge     .Lmm_done
    movslq  (%r12,%rbx,4), %rax
    addq    %rax, %rax
    movslq  (%r12,%r14,4), %rcx
    cmpq    %rax, %rcx
    jl      .Lmm_skip
    addl    $2, %r15d
    incl    %ebx
    incl    %r14d
    jmp     .Lmm_loop
.Lmm_skip:
    incl    %r14d
    jmp     .Lmm_loop
.Lmm_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maxNumOfMarkedIndices, .-maxNumOfMarkedIndices

# hs32_sift(int *a, int n, int i) —— 大顶堆下沉
.Lhs32_sift:
    movl    %esi, %esi
    movl    %edx, %edx
.Lhs_outer:
    movl    %edx, %eax
    addl    %eax, %eax
    incl    %eax
    cmpl    %esi, %eax
    jge     .Lhs_done
    movl    %eax, %r8d
    leal    1(%rax), %r9d
    cmpl    %esi, %r9d
    jge     .Lhs_cmp
    movl    (%rdi,%r9,4), %r10d
    movl    (%rdi,%rax,4), %r11d
    cmpl    %r11d, %r10d
    jle     .Lhs_cmp
    movl    %r9d, %r8d
.Lhs_cmp:
    movl    (%rdi,%rdx,4), %r10d
    movl    (%rdi,%r8,4), %r11d
    cmpl    %r10d, %r11d
    jle     .Lhs_done
    movl    %r11d, (%rdi,%rdx,4)
    movl    %r10d, (%rdi,%r8,4)
    movl    %r8d, %edx
    jmp     .Lhs_outer
.Lhs_done:
    ret

# hs32_sort(int *a, int n) —— 原地堆排序（升序）
.Lhs32_sort:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %r13d, %ebx
    sarl    $1, %ebx
    decl    %ebx
.Lhs_build:
    cmpl    $0, %ebx
    jl      .Lhs_built
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %ebx, %edx
    call    .Lhs32_sift
    decl    %ebx
    jmp     .Lhs_build
.Lhs_built:
    movl    %r13d, %ebp
    decl    %ebp
.Lhs_extract:
    cmpl    $0, %ebp
    jle     .Lhs_sort_done
    movl    (%r12), %eax
    movl    (%r12,%rbp,4), %ecx
    movl    %ecx, (%r12)
    movl    %eax, (%r12,%rbp,4)
    movq    %r12, %rdi
    movl    %ebp, %esi
    xorl    %edx, %edx
    call    .Lhs32_sift
    decl    %ebp
    jmp     .Lhs_extract
.Lhs_sort_done:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .section .note.GNU-stack,"",@progbits