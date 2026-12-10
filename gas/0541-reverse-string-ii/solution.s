# LeetCode 541. Reverse String II
# char *reverseStr(char *s, int k)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, esi = k, 返回值 rax
# 以 2k 为块原地反转每块前 min(k, 剩余长度) 个字符

    .text
    .globl  reverseStr
    .type   reverseStr, @function
reverseStr:
    xorl    %eax, %eax
.Lrs2_slen:
    cmpb    $0, (%rdi,%rax)
    je      .Lrs2_got
    incl    %eax
    jmp     .Lrs2_slen
.Lrs2_got:
    movl    %eax, %r8d              # 串长
    xorl    %r9d, %r9d              # 块起点
.Lrs2_outer:
    cmpl    %r8d, %r9d
    jge     .Lrs2_done
    movl    %r9d, %r10d
    addl    %esi, %r10d
    cmpl    %r8d, %r10d
    jle     .Lrs2_have_end
    movl    %r8d, %r10d
.Lrs2_have_end:
    movl    %r9d, %r11d
    decl    %r10d
.Lrs2_rev:
    cmpl    %r10d, %r11d
    jge     .Lrs2_next_block
    movb    (%rdi,%r11), %al
    movb    (%rdi,%r10), %dl
    movb    %dl, (%rdi,%r11)
    movb    %al, (%rdi,%r10)
    incl    %r11d
    decl    %r10d
    jmp     .Lrs2_rev
.Lrs2_next_block:
    movl    %esi, %eax
    shll    $1, %eax
    addl    %eax, %r9d
    jmp     .Lrs2_outer
.Lrs2_done:
    movq    %rdi, %rax
    ret
    .size   reverseStr, .-reverseStr

    .section .note.GNU-stack,"",@progbits