# LeetCode 1544. Make The String Great
# char *makeGood(char *s)
# 用栈扫描：若当前字符与栈顶字符大小写不同但字母相同，则弹出栈顶；否则入栈。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = 结果字符串

    .text
    .globl  makeGood
    .type   makeGood, @function
makeGood:
    leaq    make_good_buffer(%rip), %rsi
    xorl    %ecx, %ecx              # 栈长度
.Lmg_loop:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Lmg_done
    incq    %rdi

    testl   %ecx, %ecx
    jz      .Lmg_push
    movzbl  -1(%rsi,%rcx), %edx
    movl    %eax, %r8d
    subl    %edx, %r8d
    movl    %r8d, %r9d
    sarl    $31, %r9d
    xorl    %r9d, %r8d
    subl    %r9d, %r8d              # |cur - top|
    cmpl    $32, %r8d
    jne     .Lmg_push
    decl    %ecx                    # 大小写相反，弹出栈顶
    jmp     .Lmg_loop
.Lmg_push:
    movb    %al, (%rsi,%rcx)
    incl    %ecx
    jmp     .Lmg_loop
.Lmg_done:
    movb    $0, (%rsi,%rcx)
    movq    %rsi, %rax
    ret
    .size   makeGood, .-makeGood

    .bss
make_good_buffer:
    .zero   256

    .section .note.GNU-stack,"",@progbits