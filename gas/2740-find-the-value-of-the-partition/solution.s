# LeetCode 2740. Find the Value of the Partition
# int findValueOfPartition(int *nums, int numsSize)
# 排序后最优划分的两部分边界一定由相邻元素构成，答案为最小相邻差。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  findValueOfPartition
    .type   findValueOfPartition, @function
findValueOfPartition:
    cmpl    $2, %esi
    jl      .Lfvp_zero

    # 插入排序（本题 n <= 1000）
    movl    $1, %ecx
.Lfvp_outer:
    cmpl    %esi, %ecx
    jge     .Lfvp_scan
    movl    (%rdi,%rcx,4), %edx
    movl    %ecx, %r8d
.Lfvp_inner:
    testl   %r8d, %r8d
    jle     .Lfvp_place
    movl    -4(%rdi,%r8,4), %eax
    cmpl    %edx, %eax
    jle     .Lfvp_place
    movl    %eax, (%rdi,%r8,4)
    decl    %r8d
    jmp     .Lfvp_inner
.Lfvp_place:
    movl    %edx, (%rdi,%r8,4)
    incl    %ecx
    jmp     .Lfvp_outer

.Lfvp_scan:
    movl    $0x7fffffff, %eax       # 最小差值
    movl    $1, %ecx
.Lfvp_scan_loop:
    cmpl    %esi, %ecx
    jge     .Lfvp_done
    movl    (%rdi,%rcx,4), %edx
    subl    -4(%rdi,%rcx,4), %edx
    cmpl    %eax, %edx
    jge     .Lfvp_next
    movl    %edx, %eax
.Lfvp_next:
    incl    %ecx
    jmp     .Lfvp_scan_loop

.Lfvp_done:
    ret
.Lfvp_zero:
    xorl    %eax, %eax
    ret
    .size   findValueOfPartition, .-findValueOfPartition

    .section .note.GNU-stack,"",@progbits