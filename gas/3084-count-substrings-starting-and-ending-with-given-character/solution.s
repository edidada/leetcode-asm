# LeetCode 3084. Count Substrings Starting and Ending with Given Character
# long long countSubstrings(char *s, char c)
# 设 c 在 s 中出现 k 次，则起点和终点都在这些位置中的子串有
# k * (k + 1) / 2 个。
#
# System V AMD64 ABI: rdi = s, sil = c, 返回值 rax

    .text
    .globl  countSubstrings
    .type   countSubstrings, @function
countSubstrings:
    xorl    %eax, %eax              # k
    xorl    %ecx, %ecx
.Lcsu_loop:
    movzbl  (%rdi,%rcx), %edx
    testb   %dl, %dl
    jz      .Lcsu_done
    cmpb    %sil, %dl
    jne     .Lcsu_next
    incl    %eax
.Lcsu_next:
    incl    %ecx
    jmp     .Lcsu_loop
.Lcsu_done:
    movl    %eax, %edx
    incl    %edx                    # k + 1
    imulq   %rdx, %rax              # k * (k + 1)
    shrq    $1, %rax
    ret
    .size   countSubstrings, .-countSubstrings

    .section .note.GNU-stack,"",@progbits