# LeetCode 905. Sort Array By Parity
# int *sortArrayByParity(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, rdx = returnSize
# 双指针原地交换：偶数放前、奇数放后

    .text
    .globl  sortArrayByParity
    .type   sortArrayByParity, @function
sortArrayByParity:
    movl    %esi, (%rdx)
    xorl    %ecx, %ecx              # left
    leal    -1(%rsi), %r8d          # right
.Lsap_loop:
    cmpl    %r8d, %ecx
    jge     .Lsap_done
    testl   $1, (%rdi,%rcx,4)
    jz      .Lsap_left_ok           # 左端已是偶数
    testl   $1, (%rdi,%r8,4)
    jnz     .Lsap_right_odd         # 右端是奇数，右指针左移
    movl    (%rdi,%rcx,4), %eax
    movl    (%rdi,%r8,4), %r9d
    movl    %r9d, (%rdi,%rcx,4)
    movl    %eax, (%rdi,%r8,4)
    incl    %ecx
    decl    %r8d
    jmp     .Lsap_loop
.Lsap_left_ok:
    incl    %ecx
    jmp     .Lsap_loop
.Lsap_right_odd:
    decl    %r8d
    jmp     .Lsap_loop
.Lsap_done:
    movq    %rdi, %rax
    ret
    .size   sortArrayByParity, .-sortArrayByParity

    .section .note.GNU-stack,"",@progbits