# LeetCode 561. Array Partition
# int arrayPairSum(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 升序排序后取偶数下标的元素之和即为最大配对和。

    .text
    .globl  arrayPairSum
    .type   arrayPairSum, @function
arrayPairSum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    movq    %rdi, %r12
    movl    %esi, %r13d
    testl   %r13d, %r13d
    jle     .Lap_zero
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    $4, %edx
    leaq    cmp561(%rip), %rcx
    call    qsort@PLT
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lap_loop:
    cmpl    %r13d, %ecx
    jge     .Lap_done
    addl    (%r12,%rcx,4), %eax
    addl    $2, %ecx
    jmp     .Lap_loop
.Lap_done:
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lap_zero:
    xorl    %eax, %eax
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   arrayPairSum, .-arrayPairSum

    .globl  cmp561
    .type   cmp561, @function
cmp561:
    movl    (%rdi), %eax
    cmpl    (%rsi), %eax
    jl      .Lap_l
    jg      .Lap_gt
    xorl    %eax, %eax
    ret
.Lap_l:
    movl    $-1, %eax
    ret
.Lap_gt:
    movl    $1, %eax
    ret
    .size   cmp561, .-cmp561

    .section .note.GNU-stack,"",@progbits
