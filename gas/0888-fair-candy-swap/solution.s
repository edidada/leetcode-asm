# LeetCode 888. Fair Candy Swap
# int *fairCandySwap(int *aliceSizes, int aliceSizesSize,
#                    int *bobSizes, int bobSizesSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = alice, esi = n, rdx = bob, ecx = m, r8 = returnSize
# 两堆总和之差的一半即需要交换的差值，枚举 alice 的每块糖在 bob 中查找

    .text
    .globl  fairCandySwap
    .type   fairCandySwap, @function
fairCandySwap:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx              # alice
    movl    %esi, %r12d             # n
    movq    %rdx, %r13              # bob
    movl    %ecx, %r14d             # m
    movq    %r8, %r15               # returnSize
    xorq    %rax, %rax
    xorl    %ecx, %ecx
.Lfcs_sum_a:
    cmpl    %r12d, %ecx
    jge     .Lfcs_sum_a_done
    movslq  (%rbx,%rcx,4), %rdx
    addq    %rdx, %rax
    incl    %ecx
    jmp     .Lfcs_sum_a
.Lfcs_sum_a_done:
    xorq    %r9, %r9
    xorl    %ecx, %ecx
.Lfcs_sum_b:
    cmpl    %r14d, %ecx
    jge     .Lfcs_sum_b_done
    movslq  (%r13,%rcx,4), %rdx
    addq    %rdx, %r9
    incl    %ecx
    jmp     .Lfcs_sum_b
.Lfcs_sum_b_done:
    subq    %rax, %r9               # (sumB - sumA) / 2
    sarq    $1, %r9
    xorl    %r8d, %r8d
.Lfcs_outer:
    cmpl    %r12d, %r8d
    jge     .Lfcs_none
    movslq  (%rbx,%r8,4), %rax
    addq    %r9, %rax               # 目标 bob 值
    xorl    %r10d, %r10d
.Lfcs_inner:
    cmpl    %r14d, %r10d
    jge     .Lfcs_next_a
    movslq  (%r13,%r10,4), %r11
    cmpq    %rax, %r11
    je      .Lfcs_found
    incl    %r10d
    jmp     .Lfcs_inner
.Lfcs_next_a:
    incl    %r8d
    jmp     .Lfcs_outer
.Lfcs_found:
    leaq    fcs_res(%rip), %rcx
    movslq  (%rbx,%r8,4), %rdx
    movl    %edx, (%rcx)
    movslq  (%r13,%r10,4), %rdx
    movl    %edx, 4(%rcx)
    movl    $2, (%r15)
    movq    %rcx, %rax
    jmp     .Lfcs_out
.Lfcs_none:
    movl    $0, (%r15)
    leaq    fcs_res(%rip), %rax
.Lfcs_out:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   fairCandySwap, .-fairCandySwap

    .bss
    .align  4
fcs_res:
    .zero   8

    .section .note.GNU-stack,"",@progbits