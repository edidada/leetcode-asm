# LeetCode 3185. Count Pairs That Form a Complete Day II
# long long countPairs(int *hours, int hoursSize)
# 统计每个小时数对 24 的余数，再按互补余数组合计数。
# (a+b) %% 24 == 0 的配对：余数 0 与 0、12 与 12、以及 r 与 24-r（1 <= r <= 11）。
#
# System V AMD64 ABI: rdi = hours, esi = hoursSize, 返回值 rax

    .text
    .globl  countPairs
    .type   countPairs, @function
countPairs:
    leaq    cp_cnt(%rip), %r8
    xorl    %ecx, %ecx
.Lcp_zero:
    cmpl    $24, %ecx
    jge     .Lcp_count_init
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcp_zero
.Lcp_count_init:
    xorl    %ecx, %ecx
.Lcp_count:
    cmpl    %esi, %ecx
    jge     .Lcp_sum_init
    movl    (%rdi,%rcx,4), %eax
    xorl    %edx, %edx
    movl    $24, %r9d
    divl    %r9d
    incl    (%r8,%rdx,4)
    incl    %ecx
    jmp     .Lcp_count
.Lcp_sum_init:
    xorl    %eax, %eax
    movslq  (%r8), %rcx
    leaq    -1(%rcx), %rdx
    imulq   %rdx, %rcx
    shrq    $1, %rcx
    addq    %rcx, %rax
    movslq  48(%r8), %rcx
    leaq    -1(%rcx), %rdx
    imulq   %rdx, %rcx
    shrq    $1, %rcx
    addq    %rcx, %rax
    movl    $1, %ecx
.Lcp_pair:
    cmpl    $12, %ecx
    jge     .Lcp_done
    movslq  (%r8,%rcx,4), %rdx
    movl    $24, %r9d
    subl    %ecx, %r9d
    movslq  (%r8,%r9,4), %r9
    imulq   %r9, %rdx
    addq    %rdx, %rax
    incl    %ecx
    jmp     .Lcp_pair
.Lcp_done:
    ret
    .size   countPairs, .-countPairs

    .bss
    .align  8
cp_cnt:
    .zero   96

    .section .note.GNU-stack,"",@progbits