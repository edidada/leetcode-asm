# LeetCode 2609. Find the Longest Balanced Substring of a Binary String
# int findTheLongestBalancedSubstring(char *s)
# 扫描每段 0 后接 1 的连续区间，候选长度为 2*min(零个数, 一个数)。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  findTheLongestBalancedSubstring
    .type   findTheLongestBalancedSubstring, @function
findTheLongestBalancedSubstring:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lflb_loop:
    movzbl  (%rdi,%rcx), %edx
    testb   %dl, %dl
    jz      .Lflb_done
    cmpb    $48, %dl
    jne     .Lflb_next_char
    xorl    %r8d, %r8d
.Lflb_cnt_zero:
    movzbl  (%rdi,%rcx), %edx
    cmpb    $48, %dl
    jne     .Lflb_zeros_done
    incl    %r8d
    incl    %ecx
    jmp     .Lflb_cnt_zero
.Lflb_zeros_done:
    xorl    %r9d, %r9d
.Lflb_cnt_one:
    movzbl  (%rdi,%rcx), %edx
    cmpb    $49, %dl
    jne     .Lflb_ones_done
    incl    %r9d
    incl    %ecx
    jmp     .Lflb_cnt_one
.Lflb_ones_done:
    cmpl    %r9d, %r8d
    jle     .Lflb_use_one
    movl    %r9d, %r8d
.Lflb_use_one:
    addl    %r8d, %r8d
    cmpl    %eax, %r8d
    jle     .Lflb_loop
    movl    %r8d, %eax
    jmp     .Lflb_loop
.Lflb_next_char:
    incl    %ecx
    jmp     .Lflb_loop
.Lflb_done:
    ret
    .size   findTheLongestBalancedSubstring, .-findTheLongestBalancedSubstring

    .section .note.GNU-stack,"",@progbits