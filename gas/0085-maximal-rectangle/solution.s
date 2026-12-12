# LeetCode 85. Maximal Rectangle
# int maximalRectangle(char **matrix, int matrixSize, int *matrixColSize)

    .bss
    .align 8
.Lmr_h:
    .zero 2048
.Lmr_st:
    .zero 2080

    .text
    .globl maximalRectangle
    .type maximalRectangle, @function
maximalRectangle:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12
    movl    %esi, %r13d
    testl   %r13d, %r13d
    jle     .Lmr_zero
    movl    (%rdx), %r14d

    leaq    .Lmr_h(%rip), %rdi
    xorl    %eax, %eax
    movl    $512, %ecx
    rep stosl

    xorl    %ebx, %ebx
    xorl    %r15d, %r15d
.Lmr_rowloop:
    cmpl    %r13d, %r15d
    jge     .Lmr_done
    movslq  %r15d, %rax
    movq    (%r12,%rax,8), %rsi
    xorl    %r8d, %r8d
.Lmr_col:
    cmpl    %r14d, %r8d
    jge     .Lmr_hist
    movslq  %r8d, %rax
    movzbl  (%rsi,%rax), %edx
    leaq    .Lmr_h(%rip), %rdi
    cmpl    $49, %edx
    jne     .Lmr_cz
    incl    (%rdi,%rax,4)
    jmp     .Lmr_cn
.Lmr_cz:
    movl    $0, (%rdi,%rax,4)
.Lmr_cn:
    incl    %r8d
    jmp     .Lmr_col
.Lmr_hist:
    xorl    %r9d, %r9d
    xorl    %r8d, %r8d
.Lmr_hl:
    cmpl    %r14d, %r8d
    jg      .Lmr_rn
    xorl    %r11d, %r11d
    cmpl    %r14d, %r8d
    jge     .Lmr_hp
    leaq    .Lmr_h(%rip), %rdi
    movslq  %r8d, %rax
    movl    (%rdi,%rax,4), %r11d
.Lmr_hp:
    testl   %r9d, %r9d
    jz      .Lmr_push
    leaq    .Lmr_st(%rip), %rdi
    movl    %r9d, %eax
    decl    %eax
    movslq  %eax, %rax
    movl    (%rdi,%rax,4), %edx
    leaq    .Lmr_h(%rip), %rsi
    movslq  %edx, %rcx
    movl    (%rsi,%rcx,4), %ecx
    cmpl    %r11d, %ecx
    jle     .Lmr_push
    decl    %r9d
    movl    %r8d, %ecx
    testl   %r9d, %r9d
    jz      .Lmr_wok
    leaq    .Lmr_st(%rip), %rdi
    movl    %r9d, %eax
    decl    %eax
    movslq  %eax, %rax
    movl    (%rdi,%rax,4), %eax
    subl    %eax, %ecx
    decl    %ecx
.Lmr_wok:
    leaq    .Lmr_h(%rip), %rsi
    movslq  %edx, %rax
    movl    (%rsi,%rax,4), %eax
    imull   %ecx, %eax
    cmpl    %ebx, %eax
    jle     .Lmr_hp
    movl    %eax, %ebx
    jmp     .Lmr_hp
.Lmr_push:
    leaq    .Lmr_st(%rip), %rdi
    movslq  %r9d, %rax
    movl    %r8d, (%rdi,%rax,4)
    incl    %r9d
    incl    %r8d
    jmp     .Lmr_hl
.Lmr_rn:
    incl    %r15d
    jmp     .Lmr_rowloop
.Lmr_done:
    movl    %ebx, %eax
    jmp     .Lmr_out
.Lmr_zero:
    xorl    %eax, %eax
.Lmr_out:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size maximalRectangle, .-maximalRectangle

    .section .note.GNU-stack,"",@progbits
