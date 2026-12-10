# LeetCode 275. H-Index
# int hIndex(int *citations, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = citations, esi = n
# 计数数组 + 从高到低的后缀和

    .text
    .globl  hIndex
    .type   hIndex, @function
hIndex:
    leaq    hi_cnt(%rip), %r8
    xorl    %ecx, %ecx
.Lhi2_zero:
    cmpl    %esi, %ecx
    jg      .Lhi2_fill
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lhi2_zero
.Lhi2_fill:
    xorl    %ecx, %ecx
.Lhi2_loop:
    cmpl    %esi, %ecx
    jge     .Lhi2_scan_setup
    movl    (%rdi,%rcx,4), %eax
    cmpl    %esi, %eax
    jle     .Lhi2_clamped
    movl    %esi, %eax
.Lhi2_clamped:
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lhi2_loop
.Lhi2_scan_setup:
    xorl    %edx, %edx
    movl    %esi, %ecx
.Lhi2_scan:
    cmpl    $0, %ecx
    jl      .Lhi2_zero_ret
    movl    (%r8,%rcx,4), %eax
    addl    %eax, %edx
    cmpl    %ecx, %edx
    jl      .Lhi2_scan_next
    movl    %ecx, %eax
    ret
.Lhi2_scan_next:
    decl    %ecx
    jmp     .Lhi2_scan
.Lhi2_zero_ret:
    xorl    %eax, %eax
    ret
    .size   hIndex, .-hIndex

    .bss
    .align  8
hi_cnt:
    .zero   40008

    .section .note.GNU-stack,"",@progbits