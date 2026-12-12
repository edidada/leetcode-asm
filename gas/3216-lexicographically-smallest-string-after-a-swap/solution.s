# LeetCode 3216. Lexicographically Smallest String After a Swap
# char *getSmallestString(char *s)
# 最多交换一次相邻且奇偶性相同的字符。为了字典序最小，
# 找到第一个满足 s[i] > s[i+1] 且二者奇偶性相同的位置，交换后立即返回。
#
# System V AMD64 ABI: rdi = s, 返回值 rax

    .text
    .globl  getSmallestString
    .type   getSmallestString, @function
getSmallestString:
    movq    %rdi, %rax
    xorl    %ecx, %ecx
.Lgs_loop:
    movb    1(%rdi,%rcx), %dl
    testb   %dl, %dl
    jz      .Lgs_done
    movb    (%rdi,%rcx), %r8b
    movb    %r8b, %r9b
    xorb    %dl, %r9b
    testb   $1, %r9b
    jnz     .Lgs_next
    cmpb    %dl, %r8b
    jle     .Lgs_next
    movb    %dl, (%rdi,%rcx)
    movb    %r8b, 1(%rdi,%rcx)
    ret
.Lgs_next:
    incl    %ecx
    jmp     .Lgs_loop
.Lgs_done:
    ret
    .size   getSmallestString, .-getSmallestString

    .section .note.GNU-stack,"",@progbits