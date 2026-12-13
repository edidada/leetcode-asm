# LeetCode 216. Combination Sum III
# int **combinationSum3(int k, int n, int *returnSize, int **returnColumnSizes)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 枚举 1..9 的 512 个子集，命中 popcount==k 且和==n 的输出。

    .bss
    .align  8
comb216:
    .zero   20*9*4
sizes216:
    .zero   20*4
rowp216:
    .zero   20*8

    .text
    .globl  combinationSum3
    .type   combinationSum3, @function
combinationSum3:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movl    %edi, %r12d
    movl    %esi, %r13d
    movq    %rdx, %r14
    movq    %rcx, %r15
    xorl    %ebx, %ebx
    xorl    %ebp, %ebp
.Lcs_mask:
    cmpl    $512, %ebx
    jge     .Lcs_maskd
    xorl    %r8d, %r8d
    xorl    %r9d, %r9d
    xorl    %r10d, %r10d
.Lcs_bit:
    cmpl    $9, %r10d
    jge     .Lcs_bitd
    btl     %r10d, %ebx
    jnc     .Lcs_bitn
    incl    %r8d
    leal    1(%r10), %eax
    addl    %eax, %r9d
.Lcs_bitn:
    incl    %r10d
    jmp     .Lcs_bit
.Lcs_bitd:
    cmpl    %r12d, %r8d
    jne     .Lcs_maskn
    cmpl    %r13d, %r9d
    jne     .Lcs_maskn
    movl    %ebp, %eax
    imull   $36, %eax, %eax
    leaq    comb216(%rip), %rdi
    addq    %rax, %rdi
    xorl    %r10d, %r10d
    xorl    %r11d, %r11d
.Lcs_out:
    cmpl    $9, %r10d
    jge     .Lcs_outd
    btl     %r10d, %ebx
    jnc     .Lcs_outn
    leal    1(%r10), %eax
    movl    %eax, (%rdi,%r11,4)
    incl    %r11d
.Lcs_outn:
    incl    %r10d
    jmp     .Lcs_out
.Lcs_outd:
    leaq    sizes216(%rip), %rax
    movl    %r11d, (%rax,%rbp,4)
    leaq    rowp216(%rip), %rax
    movq    %rdi, (%rax,%rbp,8)
    incl    %ebp
.Lcs_maskn:
    incl    %ebx
    jmp     .Lcs_mask
.Lcs_maskd:
    movl    %ebp, (%r14)
    leaq    sizes216(%rip), %rax
    movq    %rax, (%r15)
    leaq    rowp216(%rip), %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   combinationSum3, .-combinationSum3

    .section .note.GNU-stack,"",@progbits
