# LeetCode 696. Count Binary Substrings
# int countBinarySubstrings(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 扫描连续相同字符的分组长度；只要当前组长度不超过上一组长度，
# 就说明多了一个以该位置结尾的合法子串，答案加一。

    .text
    .globl  countBinarySubstrings
    .type   countBinarySubstrings, @function
countBinarySubstrings:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
    movl    $1, %edx
    movl    $1, %r8d
.Lcb_loop:
    movzbl  (%rdi,%r8), %r9d
    testl   %r9d, %r9d
    jz      .Lcb_done
    movzbl  -1(%rdi,%r8), %r10d
    cmpl    %r10d, %r9d
    jne     .Lcb_change
    incl    %edx
    jmp     .Lcb_cmp
.Lcb_change:
    movl    %edx, %ecx
    movl    $1, %edx
.Lcb_cmp:
    cmpl    %ecx, %edx
    jg      .Lcb_next
    incl    %eax
.Lcb_next:
    incl    %r8d
    jmp     .Lcb_loop
.Lcb_done:
    ret
    .size   countBinarySubstrings, .-countBinarySubstrings

    .section .note.GNU-stack,"",@progbits
