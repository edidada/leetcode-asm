# LeetCode 169. Majority Element
# int majorityElement(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# Boyer-Moore 投票：不同元素互相抵消

    .text
    .globl  majorityElement
    .type   majorityElement, @function
majorityElement:
    movl    (%rdi), %eax            # candidate
    xorl    %edx, %edx              # count
    xorl    %ecx, %ecx
.Lme_loop:
    cmpl    %esi, %ecx
    jge     .Lme_done
    movl    (%rdi,%rcx,4), %r8d
    testl   %edx, %edx
    jnz     .Lme_compare
    movl    %r8d, %eax              # count 归零则换候选
.Lme_compare:
    cmpl    %eax, %r8d
    jne     .Lme_decrement
    incl    %edx
    jmp     .Lme_next
.Lme_decrement:
    decl    %edx
.Lme_next:
    incl    %ecx
    jmp     .Lme_loop
.Lme_done:
    ret
    .size   majorityElement, .-majorityElement

    .section .note.GNU-stack,"",@progbits