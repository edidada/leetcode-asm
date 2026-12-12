# LeetCode 117. Populating Next Right Pointers in Each Node II
# struct Node *connectII(struct Node *root)
# GAS (AT&T syntax) / System V AMD64 ABI
# Node: val 0, left 8, right 16, next 24

    .text
    .globl  connectII
    .type   connectII, @function
connectII:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movq    %rdi, %r12
    testq   %rdi, %rdi
    jz      .Lc17_done

    leaq    c17_q(%rip), %r13
    movq    %r12, (%r13)
    xorl    %ebx, %ebx
    movl    $1, %ebp
.Lc17_level:
    cmpl    %ebp, %ebx
    jge     .Lc17_done
    movl    %ebp, %r15d
    movl    %ebx, %r14d
.Lc17_link:
    cmpl    %r15d, %r14d
    jge     .Lc17_nextlevel
    movslq  %r14d, %rcx
    movq    (%r13,%rcx,8), %rax
    leal    1(%r14d), %edx
    cmpl    %r15d, %edx
    jge     .Lc17_nolink
    movslq  %edx, %rdx
    movq    (%r13,%rdx,8), %rdx
    movq    %rdx, 24(%rax)
    jmp     .Lc17_kids
.Lc17_nolink:
    movq    $0, 24(%rax)
.Lc17_kids:
    movq    8(%rax), %rdx
    testq   %rdx, %rdx
    jz      .Lc17_kid2
    movslq  %ebp, %rcx
    movq    %rdx, (%r13,%rcx,8)
    incl    %ebp
.Lc17_kid2:
    movq    16(%rax), %rdx
    testq   %rdx, %rdx
    jz      .Lc17_kid3
    movslq  %ebp, %rcx
    movq    %rdx, (%r13,%rcx,8)
    incl    %ebp
.Lc17_kid3:
    incl    %r14d
    jmp     .Lc17_link
.Lc17_nextlevel:
    movl    %r15d, %ebx
    jmp     .Lc17_level
.Lc17_done:
    movq    %r12, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   connectII, .-connectII

    .bss
    .align  8
c17_q:
    .zero   8192*8

    .section .note.GNU-stack,"",@progbits
