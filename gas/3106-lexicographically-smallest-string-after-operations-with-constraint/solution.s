# LeetCode 3106. Lexicographically Smallest String After Operations With Constraint
# char *getSmallestString(char *s, int k)
# 字符表首尾相接，修改一个字符到目标的距离取环上较短的一侧。
# 从左到右贪心：能改成 'a' 就改，否则用剩余 k 尽量减小当前字符。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 rax

    .text
    .globl  getSmallestString
    .type   getSmallestString, @function
getSmallestString:
    xorl    %ecx, %ecx              # i = 0

.Lgss_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lgss_done
    testl   %esi, %esi
    jz      .Lgss_done

    movl    %eax, %edx
    subl    $97, %edx               # d = 当前字符到 'a' 的直线距离
    movl    $26, %r8d
    subl    %edx, %r8d              # 26 - d
    cmpl    %edx, %r8d
    jge     .Lgss_have_dist
    movl    %r8d, %edx              # dist = min(d, 26 - d)

.Lgss_have_dist:
    cmpl    %edx, %esi
    jl      .Lgss_partial

    movb    $97, (%rdi,%rcx)        # 'a'
    subl    %edx, %esi
    jmp     .Lgss_next

.Lgss_partial:
    subl    %esi, %eax              # 剩余预算不足以到 'a'，尽量减小
    movb    %al, (%rdi,%rcx)
    xorl    %esi, %esi
    jmp     .Lgss_done

.Lgss_next:
    incl    %ecx
    jmp     .Lgss_loop

.Lgss_done:
    movq    %rdi, %rax
    ret
    .size   getSmallestString, .-getSmallestString

    .section .note.GNU-stack,"",@progbits