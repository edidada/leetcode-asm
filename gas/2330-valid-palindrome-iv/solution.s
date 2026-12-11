# LeetCode 2330. Valid Palindrome IV
# bool makePalindrome(char *s)
# 双指针从两端向中间比较，统计不对称的字符对数。
# 每次操作可以修改任意一个字符，因此错配对数不超过 2 即可。
#
# System V AMD64 ABI: rdi = s, 返回值 al

    .text
    .globl  makePalindrome
    .type   makePalindrome, @function
makePalindrome:
    xorl    %eax, %eax              # mismatch count
    xorl    %edx, %edx              # length
.Lmp_len:
    cmpb    $0, (%rdi,%rdx)
    je      .Lmp_len_done
    incl    %edx
    jmp     .Lmp_len
.Lmp_len_done:
    decl    %edx                    # j = n - 1
    xorl    %ecx, %ecx              # i = 0
.Lmp_pair:
    cmpl    %edx, %ecx
    jge     .Lmp_done
    movzbl  (%rdi,%rcx), %r8d
    cmpb    (%rdi,%rdx), %r8b
    je      .Lmp_next
    incl    %eax
.Lmp_next:
    incl    %ecx
    decl    %edx
    jmp     .Lmp_pair
.Lmp_done:
    cmpl    $2, %eax
    setle   %al
    movzbl  %al, %eax
    ret
    .size   makePalindrome, .-makePalindrome

    .section .note.GNU-stack,"",@progbits