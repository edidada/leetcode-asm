# LeetCode 274. H-Index
# int hIndex(int *citations, int citationsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = citations, esi = citationsSize
# 计数排序统计引用次数频次，再从高到低累加论文数

    .text
    .globl  hIndex
    .type   hIndex, @function
hIndex:
    leaq    hi_cnt(%rip), %r8
    movl    %esi, %ecx
    incl    %ecx
    xorl    %eax, %eax
.Lhi_clr:
    movl    $0, (%r8,%rax,4)
    incl    %eax
    cmpl    %ecx, %eax
    jl      .Lhi_clr
    xorl    %ecx, %ecx
.Lhi_fill:
    cmpl    %esi, %ecx
    jge     .Lhi_scan_setup
    movl    (%rdi,%rcx,4), %eax
    cmpl    %esi, %eax
    jle     .Lhi_store
    movl    %esi, %eax              # 超过 n 的按 n 计
.Lhi_store:
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lhi_fill
.Lhi_scan_setup:
    xorl    %edx, %edx
    movl    %esi, %ecx
.Lhi_scan:
    cmpl    $0, %ecx
    jl      .Lhi_none
    addl    (%r8,%rcx,4), %edx
    cmpl    %ecx, %edx
    jge     .Lhi_found
    decl    %ecx
    jmp     .Lhi_scan
.Lhi_found:
    movl    %ecx, %eax
    ret
.Lhi_none:
    xorl    %eax, %eax
    ret
    .size   hIndex, .-hIndex

    .bss
    .align  4
hi_cnt:
    .zero   400004

    .section .note.GNU-stack,"",@progbits