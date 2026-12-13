# LeetCode 993. Cousins in Binary Tree
# bool isCousins(struct TreeNode *root, int x, int y)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
qn993:
    .zero 128*8
qp993:
    .zero 128*8
dx993:
    .zero 4
dy993:
    .zero 4
px993:
    .zero 8
py993:
    .zero 8

    .text
    .globl  isCousins
    .type   isCousins, @function
isCousins:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %esi, %r12d
    movl    %edx, %r13d
    leaq    qn993(%rip), %r14
    leaq    qp993(%rip), %r15
    movl    $-1, dx993(%rip)
    movl    $-1, dy993(%rip)
    movq    %rdi, (%r14)
    movq    $0, (%r15)
    xorl    %r8d, %r8d
    movl    $1, %r9d
    xorl    %r11d, %r11d
.Lcs_lev:
    cmpl    %r9d, %r8d
    jge     .Lcs_end
    movl    %r9d, %r10d
.Lcs_pl:
    cmpl    %r10d, %r8d
    jge     .Lcs_nextlev
    movq    (%r14,%r8,8), %rax
    movq    (%r15,%r8,8), %rdx
    incl    %r8d
    movl    (%rax), %ecx
    cmpl    %r12d, %ecx
    je      .Lcs_hitx
    cmpl    %r13d, %ecx
    je      .Lcs_hity
    jmp     .Lcs_kids
.Lcs_hitx:
    cmpl    $-1, dx993(%rip)
    jne     .Lcs_kids
    movl    %r11d, dx993(%rip)
    movq    %rdx, px993(%rip)
    jmp     .Lcs_kids
.Lcs_hity:
    cmpl    $-1, dy993(%rip)
    jne     .Lcs_kids
    movl    %r11d, dy993(%rip)
    movq    %rdx, py993(%rip)
.Lcs_kids:
    movq    8(%rax), %rcx
    testq   %rcx, %rcx
    jz      .Lcs_k2
    movq    %rcx, (%r14,%r9,8)
    movq    %rax, (%r15,%r9,8)
    incl    %r9d
.Lcs_k2:
    movq    16(%rax), %rcx
    testq   %rcx, %rcx
    jz      .Lcs_pl
    movq    %rcx, (%r14,%r9,8)
    movq    %rax, (%r15,%r9,8)
    incl    %r9d
    jmp     .Lcs_pl
.Lcs_nextlev:
    incl    %r11d
    jmp     .Lcs_lev
.Lcs_end:
    movl    dx993(%rip), %eax
    cmpl    dy993(%rip), %eax
    jne     .Lcs_no
    cmpl    $-1, %eax
    je      .Lcs_no
    movq    px993(%rip), %rax
    cmpq    py993(%rip), %rax
    je      .Lcs_no
    movl    $1, %eax
    jmp     .Lcs_ret
.Lcs_no:
    xorl    %eax, %eax
.Lcs_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   isCousins, .-isCousins

    .section .note.GNU-stack,"",@progbits
