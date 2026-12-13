# LeetCode 299. Bulls and Cows
# char *getHint(char *secret, char *guess)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 一次遍历统计 bulls，并对非 bull 位置累计两串数字频次，cows = Σ min(频次)。

    .bss
    .align  8
buf299:
    .zero   32
freq299:
    .zero   20*4

    .text
    .globl  getHint
    .type   getHint, @function
getHint:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rsi, %r13
    xorl    %r14d, %r14d
    xorl    %r15d, %r15d
    leaq    freq299(%rip), %rdi
    xorl    %eax, %eax
    movl    $10, %ecx
    rep stosq
    xorl    %ebx, %ebx
.Lbc_loop:
    movzbl  (%r12,%rbx), %eax
    testb   %al, %al
    jz      .Lbc_done
    movzbl  (%r13,%rbx), %edx
    cmpl    %edx, %eax
    jne     .Lbc_diff
    incl    %r14d
    jmp     .Lbc_next
.Lbc_diff:
    leaq    freq299(%rip), %rcx
    subl    $48, %eax
    incl    (%rcx,%rax,4)
    movl    %edx, %eax
    subl    $48, %eax
    incl    40(%rcx,%rax,4)
.Lbc_next:
    incl    %ebx
    jmp     .Lbc_loop
.Lbc_done:
    xorl    %ebx, %ebx
.Lbc_cnt:
    cmpl    $10, %ebx
    jge     .Lbc_fmt
    leaq    freq299(%rip), %rcx
    movl    (%rcx,%rbx,4), %eax
    movl    40(%rcx,%rbx,4), %edx
    cmpl    %edx, %eax
    jle     .Lbc_c1
    movl    %edx, %eax
.Lbc_c1:
    addl    %eax, %r15d
    incl    %ebx
    jmp     .Lbc_cnt
.Lbc_fmt:
    leaq    buf299(%rip), %rdi
    movl    %r14d, %eax
    call    .Lbc_putnum
    movb    $65, (%rdi)
    incq    %rdi
    movl    %r15d, %eax
    call    .Lbc_putnum
    movb    $66, (%rdi)
    incq    %rdi
    movb    $0, (%rdi)
    leaq    buf299(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lbc_putnum:
    movl    $10, %r9d
    xorl    %ecx, %ecx
.Lbc_p1:
    xorl    %edx, %edx
    divl    %r9d
    addb    $48, %dl
    pushq   %rdx
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lbc_p1
.Lbc_p2:
    popq    %rdx
    movb    %dl, (%rdi)
    incq    %rdi
    decl    %ecx
    jnz     .Lbc_p2
    ret
    .size   getHint, .-getHint

    .section .note.GNU-stack,"",@progbits
