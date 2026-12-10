# LeetCode 1748. Sum of Unique Elements
# int sumOfUnique(int *nums, int numsSize)
# 元素范围 1..100，用计数数组统计出现次数，最后累加只出现一次的元素。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  sumOfUnique
    .type   sumOfUnique, @function
sumOfUnique:
    leaq    unique_counts(%rip), %r8
    xorl    %ecx, %ecx
    xorl    %eax, %eax

.Lsu_zero:
    cmpl    $101, %ecx
    jge     .Lsu_count_setup
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lsu_zero

.Lsu_count_setup:
    xorl    %ecx, %ecx
.Lsu_count:
    cmpl    %esi, %ecx
    jge     .Lsu_sum_setup
    movl    (%rdi,%rcx,4), %eax
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lsu_count

.Lsu_sum_setup:
    xorl    %edx, %edx              # sum
    movl    $1, %ecx
.Lsu_sum:
    cmpl    $101, %ecx
    jge     .Lsu_done
    cmpl    $1, (%r8,%rcx,4)
    jne     .Lsu_next
    addl    %ecx, %edx
.Lsu_next:
    incl    %ecx
    jmp     .Lsu_sum

.Lsu_done:
    movl    %edx, %eax
    ret
    .size   sumOfUnique, .-sumOfUnique

    .bss
    .align  4
unique_counts:
    .zero   404

    .section .note.GNU-stack,"",@progbits