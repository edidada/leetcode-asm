# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3678. Smallest Absent Positive Greater Than Average
    # int smallestAbsentPositiveGreaterThanAverage(int *nums, int numsSize)
    # 从小到大枚举正整数，跳过数组中已有的值，用 cand*n > sum 做精确的“大于平均值”判断。
    #
    # System V AMD64 ABI
    .text
    .globl smallestAbsentPositiveGreaterThanAverage
smallestAbsentPositiveGreaterThanAverage:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LsmallestAbsentPositiveGreaterThanAveragesum:
    cmpl %esi, %ecx
    jge .LsmallestAbsentPositiveGreaterThanAveragescan
    movslq (%rdi,%rcx,4), %rdx
    addq %rdx, %rax
    incl %ecx
    jmp .LsmallestAbsentPositiveGreaterThanAveragesum
.LsmallestAbsentPositiveGreaterThanAveragescan:
    movq %rax, %r8
    movl $1, %ecx
.LsmallestAbsentPositiveGreaterThanAveragecand:
    xorl %edx, %edx
.LsmallestAbsentPositiveGreaterThanAveragecand_chk:
    cmpl %esi, %edx
    jge .LsmallestAbsentPositiveGreaterThanAveragecand_free
    cmpl %ecx, (%rdi,%rdx,4)
    je .LsmallestAbsentPositiveGreaterThanAveragecand_present
    incl %edx
    jmp .LsmallestAbsentPositiveGreaterThanAveragecand_chk
.LsmallestAbsentPositiveGreaterThanAveragecand_present:
    incl %ecx
    jmp .LsmallestAbsentPositiveGreaterThanAveragecand
.LsmallestAbsentPositiveGreaterThanAveragecand_free:
    movslq %ecx, %rax
    imulq %rsi, %rax
    cmpq %r8, %rax
    jg .LsmallestAbsentPositiveGreaterThanAveragedone
    incl %ecx
    jmp .LsmallestAbsentPositiveGreaterThanAveragecand
.LsmallestAbsentPositiveGreaterThanAveragedone:
    movl %ecx, %eax
    ret
    .section .note.GNU-stack,"",@progbits

