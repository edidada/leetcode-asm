# LeetCode 51. N-Queens
# char ***solveNQueens(int n, int *returnSize, int **returnColumnSizes)

    .bss
    .align 8
.Lqn_n:
    .zero 4
.Lqn_solcnt:
    .zero 4
.Lqn_col:
    .zero 64
.Lqn_d1:
    .zero 128
.Lqn_d2:
    .zero 128
.Lqn_path:
    .zero 64
.Lqn_sols:
    .zero 25600

    .text
# qn_rec(edi = row)
.Lqn_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    xorl    %r13d, %r13d
.Lqn_cl:
    cmpl    .Lqn_n(%rip), %r13d
    jge     .Lqn_done
    leaq    .Lqn_col(%rip), %rax
    movslq  %r13d, %rcx
    cmpl    $0, (%rax,%rcx,4)
    jne     .Lqn_next
    movl    %r12d, %edx
    addl    %r13d, %edx
    leaq    .Lqn_d1(%rip), %rax
    movslq  %edx, %rcx
    cmpl    $0, (%rax,%rcx,4)
    jne     .Lqn_next
    movl    %r12d, %edx
    subl    %r13d, %edx
    addl    .Lqn_n(%rip), %edx
    decl    %edx
    leaq    .Lqn_d2(%rip), %rax
    movslq  %edx, %rcx
    cmpl    $0, (%rax,%rcx,4)
    jne     .Lqn_next

    leaq    .Lqn_col(%rip), %rax
    movslq  %r13d, %rcx
    movl    $1, (%rax,%rcx,4)
    movl    %r12d, %edx
    addl    %r13d, %edx
    leaq    .Lqn_d1(%rip), %rax
    movslq  %edx, %rcx
    movl    $1, (%rax,%rcx,4)
    movl    %r12d, %edx
    subl    %r13d, %edx
    addl    .Lqn_n(%rip), %edx
    decl    %edx
    leaq    .Lqn_d2(%rip), %rax
    movslq  %edx, %rcx
    movl    $1, (%rax,%rcx,4)
    leaq    .Lqn_path(%rip), %rax
    movslq  %r12d, %rcx
    movl    %r13d, (%rax,%rcx,4)

    movl    .Lqn_n(%rip), %eax
    decl    %eax
    cmpl    %eax, %r12d
    jl      .Lqn_recurse

    movl    .Lqn_solcnt(%rip), %eax
    imull   $16, %eax, %edx
    leaq    .Lqn_sols(%rip), %rsi
    movslq  %edx, %rdx
    leaq    (%rsi,%rdx,4), %rsi
    leaq    .Lqn_path(%rip), %rdi
    xorl    %ecx, %ecx
.Lqn_cp:
    cmpl    .Lqn_n(%rip), %ecx
    jge     .Lqn_cpd
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
    movl    %edx, (%rsi,%rax,4)
    incl    %ecx
    jmp     .Lqn_cp
.Lqn_cpd:
    movl    .Lqn_solcnt(%rip), %eax
    incl    %eax
    movl    %eax, .Lqn_solcnt(%rip)
    jmp     .Lqn_undo
.Lqn_recurse:
    movl    %r12d, %edi
    incl    %edi
    call    .Lqn_rec
.Lqn_undo:
    leaq    .Lqn_col(%rip), %rax
    movslq  %r13d, %rcx
    movl    $0, (%rax,%rcx,4)
    movl    %r12d, %edx
    addl    %r13d, %edx
    leaq    .Lqn_d1(%rip), %rax
    movslq  %edx, %rcx
    movl    $0, (%rax,%rcx,4)
    movl    %r12d, %edx
    subl    %r13d, %edx
    addl    .Lqn_n(%rip), %edx
    decl    %edx
    leaq    .Lqn_d2(%rip), %rax
    movslq  %edx, %rcx
    movl    $0, (%rax,%rcx,4)
.Lqn_next:
    incl    %r13d
    jmp     .Lqn_cl
.Lqn_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .globl solveNQueens
    .type solveNQueens, @function
solveNQueens:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $16, %rsp

    movl    %edi, .Lqn_n(%rip)
    movq    %rsi, %r12
    movq    %rdx, %r13

    leaq    .Lqn_col(%rip), %rdi
    xorl    %eax, %eax
    movl    $16, %ecx
    rep stosl
    leaq    .Lqn_d1(%rip), %rdi
    movl    $32, %ecx
    rep stosl
    leaq    .Lqn_d2(%rip), %rdi
    movl    $32, %ecx
    rep stosl
    leaq    .Lqn_sols(%rip), %rdi
    movl    $6400, %ecx
    rep stosl
    movl    $0, .Lqn_solcnt(%rip)

    xorl    %edi, %edi
    call    .Lqn_rec

    movl    .Lqn_solcnt(%rip), %eax
    movl    %eax, %edi
    shll    $3, %edi
    testl   %edi, %edi
    jnz     .Lqn_o1
    movl    $8, %edi
.Lqn_o1:
    call    malloc@PLT
    movq    %rax, %rbx
    movl    .Lqn_solcnt(%rip), %eax
    movl    %eax, %edi
    shll    $2, %edi
    testl   %edi, %edi
    jnz     .Lqn_o2
    movl    $4, %edi
.Lqn_o2:
    call    malloc@PLT
    movq    %rax, %r14

    xorl    %r15d, %r15d
.Lqn_sl:
    cmpl    .Lqn_solcnt(%rip), %r15d
    jge     .Lqn_sfill
    movl    .Lqn_n(%rip), %eax
    movl    %eax, %edi
    shll    $3, %edi
    call    malloc@PLT
    movq    %rax, %rdx
    movslq  %r15d, %rcx
    movq    %rdx, (%rbx,%rcx,8)
    movl    .Lqn_n(%rip), %eax
    movl    %eax, (%r14,%rcx,4)
    movl    $0, (%rsp)
.Lqn_rowl:
    movl    (%rsp), %eax
    cmpl    .Lqn_n(%rip), %eax
    jge     .Lqn_snext
    movl    .Lqn_n(%rip), %edi
    incl    %edi
    call    malloc@PLT
    movq    %rax, %rsi
    xorl    %ecx, %ecx
.Lqn_fd:
    cmpl    .Lqn_n(%rip), %ecx
    jge     .Lqn_fd_done
    movslq  %ecx, %rax
    movb    $46, (%rsi,%rax)
    incl    %ecx
    jmp     .Lqn_fd
.Lqn_fd_done:
    movl    %r15d, %eax
    imull   $16, %eax, %eax
    addl    (%rsp), %eax
    movslq  %eax, %rax
    leaq    .Lqn_sols(%rip), %rdi
    movl    (%rdi,%rax,4), %edx
    movslq  %edx, %rcx
    movb    $81, (%rsi,%rcx)
    movl    .Lqn_n(%rip), %ecx
    movslq  %ecx, %rcx
    movb    $0, (%rsi,%rcx)
    movslq  %r15d, %rax
    movq    (%rbx,%rax,8), %rdi
    movslq  (%rsp), %rax
    movq    %rsi, (%rdi,%rax,8)
    incl    (%rsp)
    jmp     .Lqn_rowl
.Lqn_snext:
    incl    %r15d
    jmp     .Lqn_sl

.Lqn_sfill:
    movl    .Lqn_solcnt(%rip), %eax
    movl    %eax, (%r12)
    movq    %r14, (%r13)
    movq    %rbx, %rax

    addq    $16, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size solveNQueens, .-solveNQueens

    .section .note.GNU-stack,"",@progbits

