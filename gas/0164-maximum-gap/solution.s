# LeetCode 164. Maximum Gap
# int maximumGap(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 复制数组后 qsort，再取相邻最大差值。

    .bss
    .align  8
buf164:
    .zero   100005*4

    .text
    .globl  maximumGap
    .type   maximumGap, @function
maximumGap:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    cmpl    $2, %r13d
    jge     .Lmg_go
    xorl    %eax, %eax
    jmp     .Lmg_ret
.Lmg_go:
    leaq    buf164(%rip), %r14
    xorl    %ecx, %ecx
.Lmg_cp:
    cmpl    %r13d, %ecx
    jge     .Lmg_cpd
    movl    (%r12,%rcx,4), %eax
    movl    %eax, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lmg_cp
.Lmg_cpd:
    movq    %r14, %rdi
    movq    %r13, %rsi
    movl    $4, %edx
    leaq    cmp_gap(%rip), %rcx
    call    qsort@PLT
    xorl    %ebx, %ebx
    xorl    %ebp, %ebp
.Lmg_sc:
    leal    1(%rbx), %eax
    cmpl    %r13d, %eax
    jge     .Lmg_scd
    movl    (%r14,%rax,4), %ecx
    subl    (%r14,%rbx,4), %ecx
    cmpl    %ebp, %ecx
    jle     .Lmg_scn
    movl    %ecx, %ebp
.Lmg_scn:
    movl    %eax, %ebx
    jmp     .Lmg_sc
.Lmg_scd:
    movl    %ebp, %eax
.Lmg_ret:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maximumGap, .-maximumGap

cmp_gap:
    movl    (%rdi), %eax
    cmpl    (%rsi), %eax
    jl      .Lmg_lt
    jg      .Lmg_gt
    xorl    %eax, %eax
    ret
.Lmg_lt:
    movl    $-1, %eax
    ret
.Lmg_gt:
    movl    $1, %eax
    ret

    .section .note.GNU-stack,"",@progbits