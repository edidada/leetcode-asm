# LeetCode 130. Surrounded Regions
# void solve(char **board, int rows, int *colSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 从四边的 'O' 出发做栈式洪水填充，临时标成 '#'；最后 '#' 还原成 'O'，剩下的 'O' 改成 'X'。

    .text
    .globl  solve
    .type   solve, @function
solve:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $40, %rsp

    movq    %rdi, %r14
    movl    %esi, %r12d
    testl   %r12d, %r12d
    jz      .Lsv_done
    movq    (%rdx), %rax
    movl    (%rax), %r13d
    testl   %r13d, %r13d
    jz      .Lsv_done

    movl    %r12d, %eax
    imull   %r13d, %eax
    movl    %eax, %edi
    imull   $4, %edi, %edi
    call    malloc@PLT
    movq    %rax, %rbx
    xorl    %ebp, %ebp

    xorl    %r15d, %r15d
.Lsv_top:
    cmpl    %r13d, %r15d
    jge     .Lsv_topd
    movl    %r15d, %edi
    call    .Lsv_try
    movl    %r12d, %eax
    decl    %eax
    imull   %r13d, %eax
    addl    %r15d, %eax
    movl    %eax, %edi
    call    .Lsv_try
    incl    %r15d
    jmp     .Lsv_top
.Lsv_topd:
    xorl    %r15d, %r15d
.Lsv_left:
    cmpl    %r12d, %r15d
    jge     .Lsv_bfs
    movl    %r15d, %eax
    imull   %r13d, %eax
    movl    %eax, %edi
    call    .Lsv_try
    movl    %r15d, %eax
    incl    %eax
    imull   %r13d, %eax
    decl    %eax
    movl    %eax, %edi
    call    .Lsv_try
    incl    %r15d
    jmp     .Lsv_left
.Lsv_bfs:
    testl   %ebp, %ebp
    jz      .Lsv_flip
    decl    %ebp
    movl    (%rbx,%rbp,4), %r10d
    movl    %r10d, %eax
    xorl    %edx, %edx
    divl    %r13d
    movl    %eax, %r8d
    movl    %edx, %r9d
    testl   %r8d, %r8d
    jz      .Lsv_noup
    movl    %r10d, %edi
    subl    %r13d, %edi
    call    .Lsv_try
.Lsv_noup:
    movl    %r8d, %eax
    incl    %eax
    cmpl    %r12d, %eax
    jge     .Lsv_nodn
    movl    %r10d, %edi
    addl    %r13d, %edi
    call    .Lsv_try
.Lsv_nodn:
    testl   %r9d, %r9d
    jz      .Lsv_nolft
    movl    %r10d, %edi
    decl    %edi
    call    .Lsv_try
.Lsv_nolft:
    movl    %r9d, %eax
    incl    %eax
    cmpl    %r13d, %eax
    jge     .Lsv_bfs
    movl    %r10d, %edi
    incl    %edi
    call    .Lsv_try
    jmp     .Lsv_bfs

# edi = 一维下标：若是 'O' 就标 '#' 并压栈
.Lsv_try:
    movl    %edi, %eax
    xorl    %edx, %edx
    divl    %r13d
    movq    (%r14,%rax,8), %rcx
    cmpb    $79, (%rcx,%rdx)
    jne     .Lsv_tryret
    movb    $35, (%rcx,%rdx)
    movl    %edi, (%rbx,%rbp,4)
    incl    %ebp
.Lsv_tryret:
    ret

.Lsv_flip:
    xorl    %r8d, %r8d
.Lsv_fl_r:
    cmpl    %r12d, %r8d
    jge     .Lsv_fin
    movq    (%r14,%r8,8), %rcx
    xorl    %r9d, %r9d
.Lsv_fl_c:
    cmpl    %r13d, %r9d
    jge     .Lsv_fl_rn
    movb    (%rcx,%r9), %al
    cmpb    $35, %al
    jne     .Lsv_chk_o
    movb    $79, (%rcx,%r9)
    jmp     .Lsv_fl_cn
.Lsv_chk_o:
    cmpb    $79, %al
    jne     .Lsv_fl_cn
    movb    $88, (%rcx,%r9)
.Lsv_fl_cn:
    incl    %r9d
    jmp     .Lsv_fl_c
.Lsv_fl_rn:
    incl    %r8d
    jmp     .Lsv_fl_r
.Lsv_fin:
    movq    %rbx, %rdi
    call    free@PLT
.Lsv_done:
    addq    $40, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   solve, .-solve

    .section .note.GNU-stack,"",@progbits