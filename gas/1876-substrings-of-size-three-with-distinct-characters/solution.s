# LeetCode 1876. Substrings of Size Three with Distinct Characters
# int countGoodSubstrings(char *s)
# 枚举每个长度为 3 的窗口，检查三个字符是否互不相同。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  countGoodSubstrings
    .type   countGoodSubstrings, @function
countGoodSubstrings:
    xorl    %eax, %eax              # 好子串个数
    xorl    %ecx, %ecx              # 窗口起点

.Lcg_loop:
    movb    (%rdi,%rcx), %r8b
    testb   %r8b, %r8b
    jz      .Lcg_done
    movb    1(%rdi,%rcx), %r9b
    testb   %r9b, %r9b
    jz      .Lcg_done
    movb    2(%rdi,%rcx), %dl
    testb   %dl, %dl
    jz      .Lcg_done

    cmpb    %r9b, %r8b
    je      .Lcg_next
    cmpb    %dl, %r8b
    je      .Lcg_next
    cmpb    %dl, %r9b
    je      .Lcg_next
    incl    %eax

.Lcg_next:
    incl    %ecx
    jmp     .Lcg_loop

.Lcg_done:
    ret
    .size   countGoodSubstrings, .-countGoodSubstrings

    .section .note.GNU-stack,"",@progbits