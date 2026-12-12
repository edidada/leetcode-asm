# LeetCode 769. Max Chunks To Make Sorted
# int maxChunksToSorted(int *arr, int arrSize)
#
# arr 是 0..n-1 的排列。扫描并维护前缀最大值，若 max == i，
# 说明前 i+1 个元素恰好是 0..i，可以切一刀。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

    .text
    .globl  maxChunksToSorted
    .type   maxChunksToSorted, @function
maxChunksToSorted:
    xorl    %ecx, %ecx              # i
    xorl    %eax, %eax              # 前缀最大值
    xorl    %edx, %edx              # 答案
.Lmcs_loop:
    cmpl    %esi, %ecx
    jge     .Lmcs_done
    movslq  %ecx, %r8
    movl    (%rdi,%r8,4), %r9d
    cmpl    %eax, %r9d
    jle     .Lmcs_chk
    movl    %r9d, %eax
.Lmcs_chk:
    cmpl    %ecx, %eax
    jne     .Lmcs_next
    incl    %edx
.Lmcs_next:
    incl    %ecx
    jmp     .Lmcs_loop
.Lmcs_done:
    movl    %edx, %eax
    ret
    .size   maxChunksToSorted, .-maxChunksToSorted

    .section .note.GNU-stack,"",@progbits
