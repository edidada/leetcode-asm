# LeetCode 52. N-Queens II
# int totalNQueens(int n)

    .bss
    .align 8
.Lq_cols:
    .zero 64
.Lq_n:
    .zero 4
.Lq_cnt:
    .zero 4

    .text
# q_rec(edi = row)
.Lq_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    cmpl    .Lq_n(%rip), %r12d
    jne     .Lqr_place
    incl    .Lq_cnt(%rip)
    jmp     .Lqr_done

.Lqr_place:
    xorl    %r14d, %r14d
.Lqr_c:
    cmpl    .Lq_n(%rip), %r14d
    jge     .Lqr_done
    xorl    %r15d, %r15d
.Lqr_chk:
    cmpl    %r12d, %r15d
    jge     .Lqr_ok
    leaq    .Lq_cols(%rip), %rax
    movslq  %r15d, %rcx
    movl    (%rax,%rcx,4), %edx
    cmpl    %r14d, %edx
    je      .Lqr_next
    movl    %r14d, %r8d
    subl    %edx, %r8d
    testl   %r8d, %r8d
    jns     .Lqr_abs
    negl    %r8d
.Lqr_abs:
    movl    %r12d, %r9d
    subl    %r15d, %r9d
    cmpl    %r9d, %r8d
    je      .Lqr_next
    incl    %r15d
    jmp     .Lqr_chk
.Lqr_ok:
    leaq    .Lq_cols(%rip), %rax
    movslq  %r12d, %rcx
    movl    %r14d, (%rax,%rcx,4)
    movl    %r12d, %edi
    incl    %edi
    call    .Lq_rec
.Lqr_next:
    incl    %r14d
    jmp     .Lqr_c

.Lqr_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .globl totalNQueens
    .type totalNQueens, @function
totalNQueens:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp

    movl    %edi, .Lq_n(%rip)
    movl    $0, .Lq_cnt(%rip)
    testl   %edi, %edi
    jz      .Lqn_fin
    xorl    %edi, %edi
    call    .Lq_rec
.Lqn_fin:
    movl    .Lq_cnt(%rip), %eax

    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size totalNQueens, .-totalNQueens

    .section .note.GNU-stack,"",@progbits
