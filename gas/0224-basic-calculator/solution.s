# LeetCode 224. Basic Calculator
# int calculate(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 递归下降：expr := term (('+'|'-') term)*, term := number | '(' expr ')' | '-' term

    .bss
    .align  8
cur224:
    .zero   8

    .text
    .globl  calculate
    .type   calculate, @function
calculate:
    pushq   %rbx
    movq    %rdi, cur224(%rip)
    call    .Lbc_expr
    popq    %rbx
    ret

.Lbc_expr:
    pushq   %rbp
    pushq   %r12
    call    .Lbc_term
    movl    %eax, %ebp
.Lbc_eloop:
    movq    cur224(%rip), %rsi
.Lbc_esp:
    cmpb    $32, (%rsi)
    jne     .Lbc_espd
    incq    %rsi
    jmp     .Lbc_esp
.Lbc_espd:
    movzbl  (%rsi), %r12d
    cmpl    $43, %r12d
    je      .Lbc_eadd
    cmpl    $45, %r12d
    je      .Lbc_esub
    jmp     .Lbc_edone
.Lbc_eadd:
    incq    %rsi
    movq    %rsi, cur224(%rip)
    call    .Lbc_term
    addl    %eax, %ebp
    jmp     .Lbc_eloop
.Lbc_esub:
    incq    %rsi
    movq    %rsi, cur224(%rip)
    call    .Lbc_term
    subl    %eax, %ebp
    jmp     .Lbc_eloop
.Lbc_edone:
    movl    %ebp, %eax
    popq    %r12
    popq    %rbp
    ret

.Lbc_term:
    pushq   %rbp
    pushq   %r12
    movq    cur224(%rip), %rsi
.Lbc_tsp:
    cmpb    $32, (%rsi)
    jne     .Lbc_tspd
    incq    %rsi
    jmp     .Lbc_tsp
.Lbc_tspd:
    movzbl  (%rsi), %eax
    cmpl    $40, %eax
    je      .Lbc_tparen
    cmpl    $45, %eax
    je      .Lbc_tneg
    xorl    %ebp, %ebp
.Lbc_tnum:
    movzbl  (%rsi), %eax
    subl    $48, %eax
    cmpl    $9, %eax
    ja      .Lbc_tnumd
    imull   $10, %ebp, %ebp
    addl    %eax, %ebp
    incq    %rsi
    jmp     .Lbc_tnum
.Lbc_tnumd:
    movq    %rsi, cur224(%rip)
    movl    %ebp, %eax
    popq    %r12
    popq    %rbp
    ret
.Lbc_tparen:
    incq    %rsi
    movq    %rsi, cur224(%rip)
    call    .Lbc_expr
    movl    %eax, %ebp
    movq    cur224(%rip), %rsi
.Lbc_p2:
    cmpb    $32, (%rsi)
    jne     .Lbc_p2d
    incq    %rsi
    jmp     .Lbc_p2
.Lbc_p2d:
    cmpb    $41, (%rsi)
    jne     .Lbc_p3
    incq    %rsi
.Lbc_p3:
    movq    %rsi, cur224(%rip)
    movl    %ebp, %eax
    popq    %r12
    popq    %rbp
    ret
.Lbc_tneg:
    incq    %rsi
    movq    %rsi, cur224(%rip)
    call    .Lbc_term
    negl    %eax
    popq    %r12
    popq    %rbp
    ret
    .size   calculate, .-calculate

    .section .note.GNU-stack,"",@progbits
