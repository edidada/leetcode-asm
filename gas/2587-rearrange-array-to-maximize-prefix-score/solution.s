# LeetCode 2587. Rearrange Array to Maximize Prefix Score
# int maxScore(int *nums, int numsSize)
# 升序排序后从最大的元素开始累加前缀和。前缀和一旦不再为正，
# 之后只会更小，直接停止；统计正前缀的个数即可。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maxScore
    .type   maxScore, @function
maxScore:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %r12, %rdi
    movl    %r13d, %esi
    call    .Lhs32_sort

    xorl    %eax, %eax              # 得分（正前缀个数）
    xorl    %ebx, %ebx              # 前缀和
    movl    %r13d, %ecx
    decl    %ecx
.Lms_loop:
    cmpl    $0, %ecx
    jl      .Lms_done
    movslq  (%r12,%rcx,4), %rdx
    addq    %rdx, %rbx
    testq   %rbx, %rbx
    jle     .Lms_done
    incl    %eax
    decl    %ecx
    jmp     .Lms_loop
.Lms_done:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maxScore, .-maxScore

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