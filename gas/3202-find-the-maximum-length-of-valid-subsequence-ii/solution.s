# LeetCode 3202. Find the Maximum Length of Valid Subsequence II
# int maximumLength(int *nums, int numsSize, int k)
# dp[target][residue] = 目标和余数为 target、且以 residue 结尾的最长子序列长度。
# 对每个 x（余数 rx），枚举 target：前一个余数应为 (target - rx + k) %% k。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  maximumLength
    .type   maximumLength, @function
maximumLength:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx
    movl    %esi, %r13d             # n
    movl    %edx, %r12d             # k
    testl   %r13d, %r13d
    jle     .Lml2_zero
    testl   %r12d, %r12d
    jle     .Lml2_zero

    leaq    mv_dp(%rip), %r14
    movl    %r12d, %ecx
    imull   %r12d, %ecx
    movq    %r14, %rdi
    xorl    %eax, %eax
    cld
    rep stosl

    xorl    %r15d, %r15d            # i
.Lml2_outer:
    cmpl    %r13d, %r15d
    jge     .Lml2_scan_init
    movl    (%rbx,%r15,4), %eax
    xorl    %edx, %edx
    divl    %r12d
    movl    %edx, %r8d              # rx = x %% k
    xorl    %ecx, %ecx              # target
.Lml2_inner:
    cmpl    %r12d, %ecx
    jge     .Lml2_next_i
    movl    %ecx, %eax
    imull   %r12d, %eax             # target * k
    movl    %ecx, %edx
    subl    %r8d, %edx
    jns     .Lml2_nonneg
    addl    %r12d, %edx
.Lml2_nonneg:
    addl    %edx, %eax              # idx1 = target*k + prevResidue
    movl    (%r14,%rax,4), %r9d
    incl    %r9d
    movl    %ecx, %eax
    imull   %r12d, %eax
    addl    %r8d, %eax              # idx2 = target*k + rx
    cmpl    %r9d, (%r14,%rax,4)
    jge     .Lml2_skip
    movl    %r9d, (%r14,%rax,4)
.Lml2_skip:
    incl    %ecx
    jmp     .Lml2_inner
.Lml2_next_i:
    incl    %r15d
    jmp     .Lml2_outer

.Lml2_scan_init:
    movl    %r12d, %edx
    imull   %r12d, %edx             # k*k
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lml2_scan:
    cmpl    %edx, %ecx
    jge     .Lml2_done
    movl    (%r14,%rcx,4), %r9d
    cmpl    %eax, %r9d
    cmovgl  %r9d, %eax
    incl    %ecx
    jmp     .Lml2_scan
.Lml2_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lml2_zero:
    xorl    %eax, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumLength, .-maximumLength

    .bss
    .align  8
mv_dp:
    .zero   4000000

    .section .note.GNU-stack,"",@progbits