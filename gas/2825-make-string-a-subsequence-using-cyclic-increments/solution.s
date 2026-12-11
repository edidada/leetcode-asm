# LeetCode 2825. Make String a Subsequence Using Cyclic Increments
# bool canMakeSubsequence(char *str1, char *str2)
# 双指针：str1 的字符可以保持不变，或加一后循环（'z' 变 'a'）。
#
# System V AMD64 ABI: rdi = str1, rsi = str2, 返回值 eax

    .text
    .globl  canMakeSubsequence
    .type   canMakeSubsequence, @function
canMakeSubsequence:
    xorl    %ecx, %ecx              # str1 下标
    xorl    %edx, %edx              # str2 下标
.Lcms_loop:
    movzbl  (%rsi,%rdx), %r8d
    testb   %r8b, %r8b
    jz      .Lcms_true
    movzbl  (%rdi,%rcx), %r9d
    testb   %r9b, %r9b
    jz      .Lcms_false
    cmpb    %r8b, %r9b
    je      .Lcms_advance
    movl    %r9d, %r10d
    incl    %r10d
    cmpb    $122, %r10b             # 'z'
    jle     .Lcms_check_next
    movl    $97, %r10d              # 'a'
.Lcms_check_next:
    cmpb    %r8b, %r10b
    jne     .Lcms_next_i
.Lcms_advance:
    incl    %edx
.Lcms_next_i:
    incl    %ecx
    jmp     .Lcms_loop
.Lcms_true:
    movl    $1, %eax
    ret
.Lcms_false:
    xorl    %eax, %eax
    ret
    .size   canMakeSubsequence, .-canMakeSubsequence

    .section .note.GNU-stack,"",@progbits