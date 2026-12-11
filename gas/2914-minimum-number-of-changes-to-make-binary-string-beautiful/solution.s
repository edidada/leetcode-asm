# LeetCode 2914. Minimum Number of Changes to Make Binary String Beautiful
# int minChangesBeautiful(char *s)
# 把字符串两两分组，每组两个字符不同则需要一次修改。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minChangesBeautiful
    .type   minChangesBeautiful, @function
minChangesBeautiful:
    xorl    %eax, %eax              # 修改次数
    xorl    %ecx, %ecx              # 分组起点
.Lmcb_loop:
    cmpb    $0, (%rdi,%rcx)
    je      .Lmcb_done
    movzbl  (%rdi,%rcx), %r8d
    cmpb    1(%rdi,%rcx), %r8b
    je      .Lmcb_next
    incl    %eax
.Lmcb_next:
    addl    $2, %ecx
    jmp     .Lmcb_loop
.Lmcb_done:
    ret
    .size   minChangesBeautiful, .-minChangesBeautiful

    .section .note.GNU-stack,"",@progbits