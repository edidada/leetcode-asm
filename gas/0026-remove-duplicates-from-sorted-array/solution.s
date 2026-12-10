# LeetCode 26. Remove Duplicates from Sorted Array
# int removeDuplicates(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 快慢指针原地去重

    .text
    .globl  removeDuplicates
    .type   removeDuplicates, @function
removeDuplicates:
    testl   %esi, %esi
    jle     .Lrd_zero
    movl    $1, %eax                # 写指针 / 新长度
    movl    $1, %ecx                # 读指针
.Lrd_loop:
    cmpl    %esi, %ecx
    jge     .Lrd_done
    movl    (%rdi,%rcx,4), %edx
    cmpl    -4(%rdi,%rax,4), %edx
    je      .Lrd_skip
    movl    %edx, (%rdi,%rax,4)
    incl    %eax
.Lrd_skip:
    incl    %ecx
    jmp     .Lrd_loop
.Lrd_done:
    ret
.Lrd_zero:
    xorl    %eax, %eax
    ret
    .size   removeDuplicates, .-removeDuplicates

    .section .note.GNU-stack,"",@progbits