# LeetCode 75. Sort Colors
# void sortColors(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize
# 荷兰国旗三指针原地划分

    .text
    .globl  sortColors
    .type   sortColors, @function
sortColors:
    xorl    %r8d, %r8d              # 0 区右界
    xorl    %r9d, %r9d              # 当前扫描位置
    movl    %esi, %r10d
    decl    %r10d                   # 2 区左界
.Lsc_loop:
    cmpl    %r10d, %r9d
    jg      .Lsc_done
    movl    (%rdi,%r9,4), %eax
    cmpl    $0, %eax
    jne     .Lsc_one
    movl    (%rdi,%r8,4), %ecx
    movl    %eax, (%rdi,%r8,4)
    movl    %ecx, (%rdi,%r9,4)
    incl    %r8d
    incl    %r9d
    jmp     .Lsc_loop
.Lsc_one:
    cmpl    $1, %eax
    jne     .Lsc_two
    incl    %r9d
    jmp     .Lsc_loop
.Lsc_two:
    movl    (%rdi,%r10,4), %ecx
    movl    %eax, (%rdi,%r10,4)
    movl    %ecx, (%rdi,%r9,4)
    decl    %r10d
    jmp     .Lsc_loop
.Lsc_done:
    ret
    .size   sortColors, .-sortColors

    .section .note.GNU-stack,"",@progbits