# LeetCode 9. Palindrome Number
# bool isPalindrome(int x)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = x, 返回值 al
# 负数必不是回文；非负数反转后与原数比较

    .text
    .globl  isPalindrome
    .type   isPalindrome, @function
isPalindrome:
    testl   %edi, %edi
    js      .Lpal_false
    movslq  %edi, %r11              # original
    movslq  %edi, %r8               # value
    xorl    %r9d, %r9d              # reversed = 0
    movl    $10, %r10d
.Lpal_loop:
    testq   %r8, %r8
    jz      .Lpal_check
    movq    %r8, %rax
    xorl    %edx, %edx
    divq    %r10                    # rax = value / 10, rdx = value % 10
    movq    %rax, %r8
    imulq   $10, %r9, %r9
    addq    %rdx, %r9
    jmp     .Lpal_loop
.Lpal_check:
    cmpq    %r11, %r9
    sete    %al
    movzbl  %al, %eax
    ret
.Lpal_false:
    xorl    %eax, %eax
    ret
    .size   isPalindrome, .-isPalindrome

    .section .note.GNU-stack,"",@progbits