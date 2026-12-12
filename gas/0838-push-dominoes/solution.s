# LeetCode 838. Push Dominoes
# char *pushDominoes(char *dominoes)
#
# 从左扫描得到向右的推力强度，从右扫描得到向左的推力强度，比较后决定每格倒向。
#
# System V AMD64 ABI: rdi = dominoes, 返回值 rax

    .text
    .globl  pushDominoes
    .type   pushDominoes, @function
pushDominoes:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    subq    $8, %rsp

    movq    %rdi, %rbx
    xorl    %r13d, %r13d
.Lpd_len:
    cmpb    $0, (%rbx,%r13)
    je      .Lpd_len_done
    incl    %r13d
    jmp     .Lpd_len
.Lpd_len_done:
    movl    %r13d, %r12d            # n

    # 向右
    xorl    %eax, %eax              # 当前力
    xorl    %ecx, %ecx
.Lpd_rl:
    cmpl    %r12d, %ecx
    jge     .Lpd_rdone
    movslq  %ecx, %rdx
    movzbl  (%rbx,%rdx), %r8d
    cmpl    $82, %r8d               # 'R'
    jne     .Lpd_r_l
    movl    %r12d, %eax
    jmp     .Lpd_rs
.Lpd_r_l:
    cmpl    $76, %r8d               # 'L'
    jne     .Lpd_r_d
    xorl    %eax, %eax
    jmp     .Lpd_rs
.Lpd_r_d:
    testl   %eax, %eax
    jz      .Lpd_rs
    decl    %eax
.Lpd_rs:
    movslq  %ecx, %rdx
    leaq    Rf(%rip), %r9
    movl    %eax, (%r9,%rdx,4)
    incl    %ecx
    jmp     .Lpd_rl
.Lpd_rdone:
    # 向左
    xorl    %eax, %eax
    leal    -1(%r12), %ecx
.Lpd_ll:
    testl   %ecx, %ecx
    js      .Lpd_ldone
    movslq  %ecx, %rdx
    movzbl  (%rbx,%rdx), %r8d
    cmpl    $76, %r8d               # 'L'
    jne     .Lpd_l_r
    movl    %r12d, %eax
    jmp     .Lpd_ls
.Lpd_l_r:
    cmpl    $82, %r8d               # 'R'
    jne     .Lpd_l_d
    xorl    %eax, %eax
    jmp     .Lpd_ls
.Lpd_l_d:
    testl   %eax, %eax
    jz      .Lpd_ls
    decl    %eax
.Lpd_ls:
    movslq  %ecx, %rdx
    leaq    Lf(%rip), %r9
    movl    %eax, (%r9,%rdx,4)
    decl    %ecx
    jmp     .Lpd_ll
.Lpd_ldone:
    xorl    %ecx, %ecx
.Lpd_out:
    cmpl    %r12d, %ecx
    jge     .Lpd_fin
    movslq  %ecx, %rdx
    leaq    Lf(%rip), %r9
    leaq    Rf(%rip), %r10
    movl    (%r9,%rdx,4), %eax
    movl    (%r10,%rdx,4), %r8d
    cmpl    %r8d, %eax
    jle     .Lpd_goR
    movb    $76, (%rbx,%rdx)        # 'L'
    jmp     .Lpd_on
.Lpd_goR:
    cmpl    %eax, %r8d
    jle     .Lpd_dot
    movb    $82, (%rbx,%rdx)        # 'R'
    jmp     .Lpd_on
.Lpd_dot:
    movb    $46, (%rbx,%rdx)        # '.'
.Lpd_on:
    incl    %ecx
    jmp     .Lpd_out
.Lpd_fin:
    movq    %rbx, %rax
    addq    $8, %rsp
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   pushDominoes, .-pushDominoes

    .bss
    .align  4
Lf:
    .zero   400020
Rf:
    .zero   400020

    .section .note.GNU-stack,"",@progbits
