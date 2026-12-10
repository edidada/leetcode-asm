# LeetCode 1426. Counting Elements
# int countElements(int *arr, int arrSize)
# 用布尔表记录出现过的值，统计满足 x+1 也出现过的 x 的个数。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

    .text
    .globl  countElements
    .type   countElements, @function
countElements:
    leaq    count_seen(%rip), %r8
    xorl    %ecx, %ecx
.Lce_zero:
    cmpl    $1002, %ecx
    jge     .Lce_mark_setup
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lce_zero

.Lce_mark_setup:
    xorl    %ecx, %ecx
.Lce_mark:
    cmpl    %esi, %ecx
    jge     .Lce_count_setup
    movl    (%rdi,%rcx,4), %edx
    movb    $1, (%r8,%rdx)
    incl    %ecx
    jmp     .Lce_mark

.Lce_count_setup:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lce_count:
    cmpl    %esi, %ecx
    jge     .Lce_done
    movl    (%rdi,%rcx,4), %edx
    cmpb    $0, 1(%r8,%rdx)
    je      .Lce_next
    incl    %eax
.Lce_next:
    incl    %ecx
    jmp     .Lce_count
.Lce_done:
    ret
    .size   countElements, .-countElements

    .bss
count_seen:
    .zero   1002

    .section .note.GNU-stack,"",@progbits