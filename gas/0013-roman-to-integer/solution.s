# LeetCode 13. Roman to Integer
# int romanToInt(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 eax
# 当前字符值小于后继字符值则减，否则加

    .text
    .globl  romanToInt
    .type   romanToInt, @function
romanToInt:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movq    %rdi, %rbx              # s
    xorl    %r12d, %r12d            # index
    xorl    %r13d, %r13d            # sum
.Lrom_loop:
    movzbl  (%rbx,%r12), %edi
    testb   %dil, %dil
    jz      .Lrom_done
    call    .Lroman_value
    movl    %eax, %r9d              # 当前值
    movzbl  1(%rbx,%r12), %edi
    testb   %dil, %dil
    jz      .Lrom_add
    call    .Lroman_value
    cmpl    %eax, %r9d
    jl      .Lrom_sub
.Lrom_add:
    addl    %r9d, %r13d
    jmp     .Lrom_next
.Lrom_sub:
    subl    %r9d, %r13d
.Lrom_next:
    incl    %r12d
    jmp     .Lrom_loop
.Lrom_done:
    movl    %r13d, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   romanToInt, .-romanToInt

# 输入 %dil = 罗马字符，输出 %eax = 数值（未知字符为 0）
.Lroman_value:
    xorl    %eax, %eax
    cmpb    $73, %dil
    je      .Lrv_i
    cmpb    $86, %dil
    je      .Lrv_v
    cmpb    $88, %dil
    je      .Lrv_x
    cmpb    $76, %dil
    je      .Lrv_l
    cmpb    $67, %dil
    je      .Lrv_c
    cmpb    $68, %dil
    je      .Lrv_d
    cmpb    $77, %dil
    je      .Lrv_m
    ret
.Lrv_i:
    movl    $1, %eax
    ret
.Lrv_v:
    movl    $5, %eax
    ret
.Lrv_x:
    movl    $10, %eax
    ret
.Lrv_l:
    movl    $50, %eax
    ret
.Lrv_c:
    movl    $100, %eax
    ret
.Lrv_d:
    movl    $500, %eax
    ret
.Lrv_m:
    movl    $1000, %eax
    ret

    .section .note.GNU-stack,"",@progbits