# LeetCode 2390. Removing Stars From a String
# char *removeStars(char *s)
# 用栈模拟：普通字符入栈，遇到 '*' 就弹出栈顶。结果写回静态缓冲区。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = 静态缓冲区

    .text
    .globl  removeStars
    .type   removeStars, @function
removeStars:
    leaq    rs_buf(%rip), %r8
    xorl    %ecx, %ecx              # stack pointer
    xorl    %edx, %edx              # input index
.Lrst_loop:
    movzbl  (%rdi,%rdx), %eax
    testb   %al, %al
    jz      .Lrst_done
    cmpb    $42, %al                # '*'
    je      .Lrst_star
    movb    %al, (%r8,%rcx)
    incl    %ecx
    jmp     .Lrst_next
.Lrst_star:
    testl   %ecx, %ecx
    jz      .Lrst_next
    decl    %ecx
.Lrst_next:
    incl    %edx
    jmp     .Lrst_loop
.Lrst_done:
    movb    $0, (%r8,%rcx)
    movq    %r8, %rax
    ret
    .size   removeStars, .-removeStars

    .bss
rs_buf:
    .zero   100002

    .section .note.GNU-stack,"",@progbits