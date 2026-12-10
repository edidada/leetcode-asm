# LeetCode 213. House Robber II
# int rob2(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = n
# 环形拆成两段线性 DP：[0, n-1) 与 [1, n)

    .text
    .globl  rob2
    .type   rob2, @function
rob2:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    movq    %rdi, %rbx
    movl    %esi, %ebp
    cmpl    $1, %ebp
    jne     .Lhr2_two
    movl    (%rbx), %eax
    jmp     .Lhr2_out
.Lhr2_two:
    movq    %rbx, %rdi
    xorl    %esi, %esi
    movl    %ebp, %edx
    decl    %edx
    call    .Lrob_line
    movl    %eax, %r12d
    movq    %rbx, %rdi
    movl    $1, %esi
    movl    %ebp, %edx
    call    .Lrob_line
    movl    %eax, %ecx
    movl    %r12d, %eax
    cmpl    %ecx, %eax
    jge     .Lhr2_out
    movl    %ecx, %eax
.Lhr2_out:
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   rob2, .-rob2

# 线性打家劫舍：[rsi, rdx)
.Lrob_line:
    movl    (%rdi,%rsi,4), %eax
    xorl    %r8d, %r8d              # prev2
    movl    %esi, %ecx
    incl    %ecx
.Lrl2_l:
    cmpl    %edx, %ecx
    jge     .Lrl2_d
    movl    (%rdi,%rcx,4), %r9d
    addl    %r8d, %r9d              # cur = prev2 + x
    movl    %eax, %r10d             # prev1
    cmpl    %r9d, %r10d
    jge     .Lrl2_keep
    movl    %r9d, %r10d
.Lrl2_keep:
    movl    %eax, %r8d
    movl    %r10d, %eax
    incl    %ecx
    jmp     .Lrl2_l
.Lrl2_d:
    ret

    .section .note.GNU-stack,"",@progbits