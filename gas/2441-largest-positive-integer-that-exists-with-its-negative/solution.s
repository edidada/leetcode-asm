# LeetCode 2441. Largest Positive Integer That Exists With Its Negative
# int findMaxK(int *nums, int numsSize)
# 用两个标记数组分别记录出现过的正整数和负整数绝对值，再从大到小找共同值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  findMaxK
    .type   findMaxK, @function
findMaxK:
    leaq    findmaxk_pos(%rip), %r8
    leaq    findmaxk_neg(%rip), %r9
    xorl    %ecx, %ecx
.Lfm_zero:
    cmpl    $1001, %ecx
    jge     .Lfm_mark
    movb    $0, (%r8,%rcx)
    movb    $0, (%r9,%rcx)
    incl    %ecx
    jmp     .Lfm_zero

.Lfm_mark:
    xorl    %ecx, %ecx
.Lfm_mark_loop:
    cmpl    %esi, %ecx
    jge     .Lfm_scan
    movl    (%rdi,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lfm_next
    jl      .Lfm_negative
    movb    $1, (%r8,%rax)
    jmp     .Lfm_next
.Lfm_negative:
    negl    %eax
    movb    $1, (%r9,%rax)
.Lfm_next:
    incl    %ecx
    jmp     .Lfm_mark_loop

.Lfm_scan:
    movl    $1000, %ecx
.Lfm_scan_loop:
    cmpl    $1, %ecx
    jl      .Lfm_none
    cmpb    $0, (%r8,%rcx)
    je      .Lfm_s_next
    cmpb    $0, (%r9,%rcx)
    je      .Lfm_s_next
    movl    %ecx, %eax
    ret
.Lfm_s_next:
    decl    %ecx
    jmp     .Lfm_scan_loop

.Lfm_none:
    movl    $-1, %eax
    ret
    .size   findMaxK, .-findMaxK

    .bss
findmaxk_pos:
    .zero   1001
findmaxk_neg:
    .zero   1001

    .section .note.GNU-stack,"",@progbits