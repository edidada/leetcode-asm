# LeetCode 287. Find the Duplicate Number
# int findDuplicate(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 把数组当作链表 i -> nums[i]，Floyd 判环后从头同步前进找环入口

    .text
    .globl  findDuplicate
    .type   findDuplicate, @function
findDuplicate:
    movl    (%rdi), %eax            # 慢指针
    movl    %eax, %ecx              # 快指针
.Lfd_step:
    movslq  %eax, %rdx
    movl    (%rdi,%rdx,4), %eax     # 慢走一步
    movslq  %ecx, %rdx
    movl    (%rdi,%rdx,4), %edx
    movslq  %edx, %rcx
    movl    (%rdi,%rcx,4), %ecx     # 快走两步
    cmpl    %ecx, %eax
    jne     .Lfd_step
    movl    (%rdi), %r8d            # 从头出发
.Lfd_entry:
    cmpl    %eax, %r8d
    je      .Lfd_found
    movslq  %r8d, %rdx
    movl    (%rdi,%rdx,4), %r8d
    movslq  %eax, %rdx
    movl    (%rdi,%rdx,4), %eax
    jmp     .Lfd_entry
.Lfd_found:
    movl    %r8d, %eax
    ret
    .size   findDuplicate, .-findDuplicate

    .section .note.GNU-stack,"",@progbits