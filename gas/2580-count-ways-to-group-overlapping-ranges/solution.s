# LeetCode 2580. Count Ways to Group Overlapping Ranges
# int countWays(int **ranges, int rangesSize, int *rangesColSize)
# 按左端点排序后合并相交区间，得到 g 个互不重叠的组。每个组可以自由地
# 分到第一段或第二段，所以答案为 2^g mod 1e9+7。用快速幂计算。
#
# System V AMD64 ABI: rdi = ranges, esi = rangesSize, rdx = rangesColSize

    .text
    .globl  countWays
    .type   countWays, @function
countWays:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    cw_arr(%rip), %r14
    xorl    %ecx, %ecx
.Lcw_copy:
    cmpl    %r13d, %ecx
    jge     .Lcw_copied
    movq    (%r12,%rcx,8), %rax
    movq    %rax, (%r14,%rcx,8)
    incl    %ecx
    jmp     .Lcw_copy
.Lcw_copied:
    movq    %r14, %rdi
    movl    %r13d, %esi
    call    .Lhs_ranges

    xorl    %ebx, %ebx              # 组数
    xorl    %ebp, %ebp              # 当前下标
.Lcw_merge:
    cmpl    %r13d, %ebp
    jge     .Lcw_merged
    movq    (%r14,%rbp,8), %r8
    movl    4(%r8), %r10d           # 当前组的右端点
    incl    %ebp
.Lcw_inner:
    cmpl    %r13d, %ebp
    jge     .Lcw_group_done
    movq    (%r14,%rbp,8), %r8
    movl    (%r8), %eax             # 下一个区间的左端点
    cmpl    %r10d, %eax
    jg      .Lcw_group_done         # 与当前组不相交
    movl    4(%r8), %eax
    cmpl    %r10d, %eax
    jle     .Lcw_inner_next
    movl    %eax, %r10d             # 扩展右端点
.Lcw_inner_next:
    incl    %ebp
    jmp     .Lcw_inner
.Lcw_group_done:
    incl    %ebx
    jmp     .Lcw_merge
.Lcw_merged:
    movq    $1, %rdi                # 结果
    movl    $2, %r8d
    movl    $1000000007, %r9d
    movl    %ebx, %ecx
.Lcw_pw:
    testl   %ecx, %ecx
    jz      .Lcw_pw_done
    testl   $1, %ecx
    jz      .Lcw_square
    movq    %rdi, %rax
    imulq   %r8, %rax
    xorl    %edx, %edx
    divq    %r9
    movq    %rdx, %rdi
.Lcw_square:
    movq    %r8, %rax
    imulq   %rax, %rax
    xorl    %edx, %edx
    divq    %r9
    movq    %rdx, %r8
    shrl    $1, %ecx
    jmp     .Lcw_pw
.Lcw_pw_done:
    movq    %rdi, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   countWays, .-countWays

# rg_sift(int **a, int n, int i) —— 按区间左端点比较的大顶堆下沉
.Lrg_sift:
    movl    %esi, %esi
    movl    %edx, %edx
.Lrg_outer:
    movl    %edx, %eax
    addl    %eax, %eax
    incl    %eax
    cmpl    %esi, %eax
    jge     .Lrg_done
    movl    %eax, %r8d
    leal    1(%rax), %r9d
    cmpl    %esi, %r9d
    jge     .Lrg_cmp
    movq    (%rdi,%r9,8), %r10
    movq    (%rdi,%rax,8), %r11
    movl    (%r10), %ecx
    cmpl    (%r11), %ecx
    jle     .Lrg_cmp
    movl    %r9d, %r8d
.Lrg_cmp:
    movq    (%rdi,%rdx,8), %r10
    movq    (%rdi,%r8,8), %r11
    movl    (%r11), %ecx
    cmpl    (%r10), %ecx
    jle     .Lrg_done
    movq    (%rdi,%rdx,8), %r9
    movq    %r11, (%rdi,%rdx,8)
    movq    %r9, (%rdi,%r8,8)
    movl    %r8d, %edx
    jmp     .Lrg_outer
.Lrg_done:
    ret

# hs_ranges(int **a, int n) —— 按左端点升序堆排序
.Lhs_ranges:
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
.Lhr_build:
    cmpl    $0, %ebx
    jl      .Lhr_built
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    %ebx, %edx
    call    .Lrg_sift
    decl    %ebx
    jmp     .Lhr_build
.Lhr_built:
    movl    %r13d, %ebp
    decl    %ebp
.Lhr_extract:
    cmpl    $0, %ebp
    jle     .Lhr_done
    movq    (%r12), %rax
    movq    (%r12,%rbp,8), %rcx
    movq    %rcx, (%r12)
    movq    %rax, (%r12,%rbp,8)
    movq    %r12, %rdi
    movl    %ebp, %esi
    xorl    %edx, %edx
    call    .Lrg_sift
    decl    %ebp
    jmp     .Lhr_extract
.Lhr_done:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  8
cw_arr:
    .zero   800040

    .section .note.GNU-stack,"",@progbits