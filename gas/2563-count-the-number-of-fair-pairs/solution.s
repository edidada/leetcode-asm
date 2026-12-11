# LeetCode 2563. Count the Number of Fair Pairs
# long long countFairPairs(int *nums, int numsSize, int lower, int upper)
# 先排序（堆排序），再统计和 <= T 的数对个数（双指针），答案为
# count(<= upper) - count(<= lower - 1)。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = lower,
#                     ecx = upper, 返回值 rax

    .text
    .globl  countFairPairs
    .type   countFairPairs, @function
countFairPairs:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    %edx, %r14d             # lower
    movl    %ecx, %r15d             # upper

    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lhs32_sort

    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %r15d, %edx
    call    .Lcp_count_leq
    movq    %rax, %rbx

    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %r14d, %edx
    decl    %edx
    call    .Lcp_count_leq
    subq    %rax, %rbx
    movq    %rbx, %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countFairPairs, .-countFairPairs

# cp_count_leq(int *a, int n, int t) —— 统计 i < j 且 a[i] + a[j] <= t 的数对
.Lcp_count_leq:
    movslq  %edx, %rdx
    xorl    %eax, %eax              # 计数
    xorl    %ecx, %ecx              # lo
    movl    %esi, %r8d
    decl    %r8d                    # hi
.Lcp_loop:
    cmpl    %r8d, %ecx
    jge     .Lcp_done
    movslq  (%rdi,%rcx,4), %r9
    movslq  (%rdi,%r8,4), %r10
    addq    %r10, %r9
    cmpq    %rdx, %r9
    jg      .Lcp_shrink
    movl    %r8d, %r11d
    subl    %ecx, %r11d             # hi - lo
    addq    %r11, %rax
    incl    %ecx
    jmp     .Lcp_loop
.Lcp_shrink:
    decl    %r8d
    jmp     .Lcp_loop
.Lcp_done:
    ret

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