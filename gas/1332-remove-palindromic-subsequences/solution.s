# LeetCode 1332. Remove Palindromic Subsequences
# int removePalindromeSub(char *s)
# 空串返回 0；本身是回文串返回 1；否则返回 2
# （因为只含 'a'、'b'，可以先删掉所有 'a'，再删掉所有 'b'）。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  removePalindromeSub
    .type   removePalindromeSub, @function
removePalindromeSub:
    xorl    %ecx, %ecx
.Lrp_length:
    cmpb    $0, (%rdi,%rcx)
    je      .Lrp_length_done
    incl    %ecx
    jmp     .Lrp_length

.Lrp_length_done:
    testl   %ecx, %ecx
    jz      .Lrp_zero

    xorl    %edx, %edx              # 左指针
    movl    %ecx, %r8d
    decl    %r8d                    # 右指针
.Lrp_check:
    cmpl    %r8d, %edx
    jge     .Lrp_one
    movb    (%rdi,%rdx), %al
    cmpb    (%rdi,%r8), %al
    jne     .Lrp_two
    incl    %edx
    decl    %r8d
    jmp     .Lrp_check

.Lrp_zero:
    xorl    %eax, %eax
    ret
.Lrp_one:
    movl    $1, %eax
    ret
.Lrp_two:
    movl    $2, %eax
    ret
    .size   removePalindromeSub, .-removePalindromeSub

    .section .note.GNU-stack,"",@progbits