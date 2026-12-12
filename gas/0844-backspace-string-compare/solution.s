# LeetCode 844. Backspace String Compare
# bool backspaceCompare(char *s, char *t)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, rsi = t, 返回值 al
# 分别用静态缓冲区当栈处理退格，再逐字符比较结果

    .text
    .globl  backspaceCompare
    .type   backspaceCompare, @function
backspaceCompare:
    leaq    backspace_s(%rip), %r8
    xorl    %ecx, %ecx
.Lbc_loop_s:
    movb    (%rdi), %al
    testb   %al, %al
    jz      .Lbc_done_s
    cmpb    $35, %al                # '#'
    jne     .Lbc_push_s
    testl   %ecx, %ecx
    jz      .Lbc_next_s
    decl    %ecx
    jmp     .Lbc_next_s
.Lbc_push_s:
    movb    %al, (%r8,%rcx)
    incl    %ecx
.Lbc_next_s:
    incq    %rdi
    jmp     .Lbc_loop_s
.Lbc_done_s:
    movb    $0, (%r8,%rcx)
    leaq    backspace_t(%rip), %r8
    xorl    %ecx, %ecx
.Lbc_loop_t:
    movb    (%rsi), %al
    testb   %al, %al
    jz      .Lbc_done_t
    cmpb    $35, %al
    jne     .Lbc_push_t
    testl   %ecx, %ecx
    jz      .Lbc_next_t
    decl    %ecx
    jmp     .Lbc_next_t
.Lbc_push_t:
    movb    %al, (%r8,%rcx)
    incl    %ecx
.Lbc_next_t:
    incq    %rsi
    jmp     .Lbc_loop_t
.Lbc_done_t:
    movb    $0, (%r8,%rcx)
    leaq    backspace_s(%rip), %r8
    leaq    backspace_t(%rip), %r9
.Lbc_compare:
    movb    (%r8), %al
    cmpb    (%r9), %al
    jne     .Lbc_false
    testb   %al, %al
    jz      .Lbc_true
    incq    %r8
    incq    %r9
    jmp     .Lbc_compare
.Lbc_true:
    movl    $1, %eax
    ret
.Lbc_false:
    xorl    %eax, %eax
    ret
    .size   backspaceCompare, .-backspaceCompare

    .bss
backspace_s:
    .zero   256
backspace_t:
    .zero   256

    .section .note.GNU-stack,"",@progbits
