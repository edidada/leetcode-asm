# LeetCode 1991. Find the Middle Index in Array
# int findMiddleIndex(int *nums, int numsSize)
# 先求总和，再从左向右扫描，维护左侧和，判断左右两侧和是否相等。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  findMiddleIndex
    .type   findMiddleIndex, @function
findMiddleIndex:
    xorl    %r8d, %r8d              # 总和
    xorl    %ecx, %ecx
.Lfm_sum:
    cmpl    %esi, %ecx
    jge     .Lfm_scan
    addl    (%rdi,%rcx,4), %r8d
    incl    %ecx
    jmp     .Lfm_sum

.Lfm_scan:
    xorl    %ecx, %ecx              # 下标
    xorl    %r9d, %r9d              # 左侧和
.Lfm_loop:
    cmpl    %esi, %ecx
    jge     .Lfm_none
    movl    (%rdi,%rcx,4), %eax
    movl    %r8d, %edx
    subl    %r9d, %edx
    subl    %eax, %edx              # 右侧和
    cmpl    %r9d, %edx
    je      .Lfm_found
    addl    %eax, %r9d
    incl    %ecx
    jmp     .Lfm_loop

.Lfm_found:
    movl    %ecx, %eax
    ret
.Lfm_none:
    movl    $-1, %eax
    ret
    .size   findMiddleIndex, .-findMiddleIndex

    .section .note.GNU-stack,"",@progbits