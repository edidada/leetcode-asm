# LeetCode 2357. Make Array Zero by Subtracting Equal Amounts
# int minimumOperationsZero(int *nums, int numsSize)
# 每次操作只能选一个正数 x，把所有正数减去 x。
# 答案就是不同正数的个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minimumOperationsZero
    .type   minimumOperationsZero, @function
minimumOperationsZero:
    leaq    minops_seen(%rip), %r8
    xorl    %ecx, %ecx
.Lmo_zero:
    cmpl    $101, %ecx
    jge     .Lmo_scan
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lmo_zero

.Lmo_scan:
    xorl    %eax, %eax              # distinct positive count
    xorl    %ecx, %ecx
.Lmo_scan_loop:
    cmpl    %esi, %ecx
    jge     .Lmo_done
    movl    (%rdi,%rcx,4), %edx
    testl   %edx, %edx
    jle     .Lmo_next
    cmpb    $0, (%r8,%rdx)
    jne     .Lmo_next
    movb    $1, (%r8,%rdx)
    incl    %eax
.Lmo_next:
    incl    %ecx
    jmp     .Lmo_scan_loop

.Lmo_done:
    ret
    .size   minimumOperationsZero, .-minimumOperationsZero

    .bss
minops_seen:
    .zero   101

    .section .note.GNU-stack,"",@progbits