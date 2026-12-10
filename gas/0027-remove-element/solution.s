# LeetCode 27. Remove Element
# int removeElement(int *nums, int numsSize, int val)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, edx = val
# 快慢指针保留不等于 val 的元素

    .text
    .globl  removeElement
    .type   removeElement, @function
removeElement:
    xorl    %eax, %eax              # 写指针
    xorl    %ecx, %ecx              # 读指针
.Lre_loop:
    cmpl    %esi, %ecx
    jge     .Lre_done
    movl    (%rdi,%rcx,4), %r8d
    cmpl    %edx, %r8d
    je      .Lre_skip
    movl    %r8d, (%rdi,%rax,4)
    incl    %eax
.Lre_skip:
    incl    %ecx
    jmp     .Lre_loop
.Lre_done:
    ret
    .size   removeElement, .-removeElement

    .section .note.GNU-stack,"",@progbits