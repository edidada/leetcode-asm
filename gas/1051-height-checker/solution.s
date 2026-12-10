# LeetCode 1051. Height Checker
# int heightChecker(int *heights, int heightsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = heights, esi = heightsSize
# 身高范围 1..100，计数排序后与原数组逐位比较统计错位个数

    .text
    .globl  heightChecker
    .type   heightChecker, @function
heightChecker:
    leaq    hc_cnt(%rip), %r8
    xorl    %ecx, %ecx
.Lhc_clr:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $101, %ecx
    jl      .Lhc_clr
    xorl    %ecx, %ecx
.Lhc_fill:
    cmpl    %esi, %ecx
    jge     .Lhc_scan_setup
    movl    (%rdi,%rcx,4), %eax
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lhc_fill
.Lhc_scan_setup:
    xorl    %ecx, %ecx              # 原数组下标
    xorl    %edx, %edx              # 当前身高值
    xorl    %r9d, %r9d              # 错位个数
.Lhc_vloop:
    cmpl    $100, %edx
    jg      .Lhc_done
    movl    (%r8,%rdx,4), %eax      # 该身高个数
    testl   %eax, %eax
    jz      .Lhc_next_v
.Lhc_rep:
    movl    (%rdi,%rcx,4), %r10d
    cmpl    %edx, %r10d
    je      .Lhc_ok
    incl    %r9d
.Lhc_ok:
    incl    %ecx
    decl    %eax
    jnz     .Lhc_rep
.Lhc_next_v:
    incl    %edx
    jmp     .Lhc_vloop
.Lhc_done:
    movl    %r9d, %eax
    ret
    .size   heightChecker, .-heightChecker

    .bss
    .align  4
hc_cnt:
    .zero   404

    .section .note.GNU-stack,"",@progbits