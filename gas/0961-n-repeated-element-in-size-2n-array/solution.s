# LeetCode 961. N-Repeated Element in Size 2N Array
# int repeatedNTimes(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 用标记数组找第一个重复出现的值

    .text
    .globl  repeatedNTimes
    .type   repeatedNTimes, @function
repeatedNTimes:
    leaq    repeated_seen(%rip), %r8
    xorl    %eax, %eax
.Lrnt_zero:
    movb    $0, (%r8,%rax)
    incl    %eax
    cmpl    $10000, %eax
    jl      .Lrnt_zero
    xorl    %ecx, %ecx
.Lrnt_loop:
    cmpl    %esi, %ecx
    jge     .Lrnt_not_found
    movl    (%rdi,%rcx,4), %eax
    cmpb    $0, (%r8,%rax)
    jne     .Lrnt_found
    movb    $1, (%r8,%rax)
    incl    %ecx
    jmp     .Lrnt_loop
.Lrnt_found:
    ret
.Lrnt_not_found:
    movl    $-1, %eax
    ret
    .size   repeatedNTimes, .-repeatedNTimes

    .bss
repeated_seen:
    .zero   10000

    .section .note.GNU-stack,"",@progbits