# LeetCode 2154. Keep Multiplying Found Values by Two
# int findFinalValue(int *nums, int numsSize, int original)
# 用布尔集合记录出现过的数，只要 original 还在集合中就不断乘二。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = original

    .text
    .globl  findFinalValue
    .type   findFinalValue, @function
findFinalValue:
    leaq    multiply_set(%rip), %r8
    xorl    %ecx, %ecx
.Lfv_zero:
    cmpl    $1001, %ecx
    jge     .Lfv_fill
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lfv_zero

.Lfv_fill:
    xorl    %ecx, %ecx
.Lfv_fill_loop:
    cmpl    %esi, %ecx
    jge     .Lfv_multiply
    movl    (%rdi,%rcx,4), %eax
    cmpl    $1000, %eax
    jg      .Lfv_fill_next
    cmpl    $0, %eax
    jl      .Lfv_fill_next
    movb    $1, (%r8,%rax)
.Lfv_fill_next:
    incl    %ecx
    jmp     .Lfv_fill_loop

.Lfv_multiply:
    movl    %edx, %eax              # 当前值
.Lfv_mult_loop:
    testl   %eax, %eax
    jz      .Lfv_done
    cmpl    $1000, %eax
    jg      .Lfv_done
    cmpb    $0, (%r8,%rax)
    je      .Lfv_done
    addl    %eax, %eax
    jmp     .Lfv_mult_loop

.Lfv_done:
    ret
    .size   findFinalValue, .-findFinalValue

    .bss
multiply_set:
    .zero   1001

    .section .note.GNU-stack,"",@progbits