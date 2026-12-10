# LeetCode 1018. Binary Prefix Divisible By 5
# bool *prefixesDivBy5(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, rdx = returnSize
# 滚动余数 rem = (rem * 2 + bit) % 5，余数为 0 即该前缀可被 5 整除

    .text
    .globl  prefixesDivBy5
    .type   prefixesDivBy5, @function
prefixesDivBy5:
    movq    %rdx, %r9               # returnSize
    leaq    pdb5_res(%rip), %r8
    movl    %esi, (%r9)
    xorl    %eax, %eax              # 余数
    xorl    %ecx, %ecx
.Lpdb_loop:
    cmpl    %esi, %ecx
    jge     .Lpdb_done
    addl    %eax, %eax
    addl    (%rdi,%rcx,4), %eax
    cmpl    $5, %eax
    jl      .Lpdb_store
    subl    $5, %eax
.Lpdb_store:
    testl   %eax, %eax
    sete    %dl
    movb    %dl, (%r8,%rcx)
    incl    %ecx
    jmp     .Lpdb_loop
.Lpdb_done:
    movq    %r8, %rax
    ret
    .size   prefixesDivBy5, .-prefixesDivBy5

    .bss
pdb5_res:
    .zero   100001

    .section .note.GNU-stack,"",@progbits