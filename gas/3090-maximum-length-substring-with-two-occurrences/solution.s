# LeetCode 3090. Maximum Length Substring With Two Occurrences
# int maximumLengthSubstring(char *s)
# 滑动窗口，保证窗口内每个字符出现次数不超过 2。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  maximumLengthSubstring
    .type   maximumLengthSubstring, @function
maximumLengthSubstring:
    subq    $128, %rsp
    movq    %rdi, %r8               # s

    movq    %rsp, %rdi
    xorl    %eax, %eax
    movl    $26, %ecx
    cld
    rep stosl                       # 清空 26 个计数器

    xorl    %r9d, %r9d              # left
    xorl    %r10d, %r10d            # right
    xorl    %r11d, %r11d            # best

.Lmls_loop:
    movzbl  (%r8,%r10), %eax
    testb   %al, %al
    jz      .Lmls_done
    subl    $97, %eax               # 'a'
    movl    (%rsp,%rax,4), %ecx
    incl    %ecx
    movl    %ecx, (%rsp,%rax,4)

.Lmls_shrink:
    cmpl    $2, %ecx
    jle     .Lmls_window_ok
    movzbl  (%r8,%r9), %edx
    subl    $97, %edx
    decl    (%rsp,%rdx,4)
    incl    %r9d
    movl    (%rsp,%rax,4), %ecx
    jmp     .Lmls_shrink

.Lmls_window_ok:
    movl    %r10d, %edx
    subl    %r9d, %edx
    incl    %edx
    cmpl    %r11d, %edx
    jle     .Lmls_advance
    movl    %edx, %r11d

.Lmls_advance:
    incl    %r10d
    jmp     .Lmls_loop

.Lmls_done:
    movl    %r11d, %eax
    addq    $128, %rsp
    ret
    .size   maximumLengthSubstring, .-maximumLengthSubstring

    .section .note.GNU-stack,"",@progbits