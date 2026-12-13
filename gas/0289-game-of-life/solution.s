# LeetCode 289. Game of Life
# void gameOfLife(int **board, int boardSize, int *boardColSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 位编码原地更新：bit0 存原状态，bit1 存新状态，最后整体右移一位。

    .text
    .globl  gameOfLife
    .type   gameOfLife, @function
gameOfLife:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    (%rdx), %r14d
    xorl    %ebx, %ebx
.Lgl_row:
    cmpl    %r13d, %ebx
    jge     .Lgl_rowd
    xorl    %ebp, %ebp
.Lgl_col:
    cmpl    %r14d, %ebp
    jge     .Lgl_cold
    xorl    %r15d, %r15d
    movl    $-1, %r8d
.Lgl_di:
    cmpl    $1, %r8d
    jg      .Lgl_did
    movl    $-1, %r9d
.Lgl_dj:
    cmpl    $1, %r9d
    jg      .Lgl_djd
    movl    %r8d, %eax
    orl     %r9d, %eax
    jz      .Lgl_djn
    leal    (%rbx,%r8), %eax
    testl   %eax, %eax
    js      .Lgl_djn
    cmpl    %r13d, %eax
    jge     .Lgl_djn
    leal    (%rbp,%r9), %edx
    testl   %edx, %edx
    js      .Lgl_djn
    cmpl    %r14d, %edx
    jge     .Lgl_djn
    movq    (%r12,%rax,8), %r10
    movl    (%r10,%rdx,4), %ecx
    andl    $1, %ecx
    addl    %ecx, %r15d
.Lgl_djn:
    incl    %r9d
    jmp     .Lgl_dj
.Lgl_djd:
    incl    %r8d
    jmp     .Lgl_di
.Lgl_did:
    movq    (%r12,%rbx,8), %rax
    movl    (%rax,%rbp,4), %ecx
    movl    %ecx, %edx
    andl    $1, %edx
    testl   %edx, %edx
    jz      .Lgl_dead
    cmpl    $2, %r15d
    jl      .Lgl_store
    cmpl    $3, %r15d
    jg      .Lgl_store
    orl     $2, %ecx
    jmp     .Lgl_store
.Lgl_dead:
    cmpl    $3, %r15d
    jne     .Lgl_store
    orl     $2, %ecx
.Lgl_store:
    movl    %ecx, (%rax,%rbp,4)
    incl    %ebp
    jmp     .Lgl_col
.Lgl_cold:
    incl    %ebx
    jmp     .Lgl_row
.Lgl_rowd:
    xorl    %ebx, %ebx
.Lgl_sr:
    cmpl    %r13d, %ebx
    jge     .Lgl_sd
    xorl    %ebp, %ebp
.Lgl_sc:
    cmpl    %r14d, %ebp
    jge     .Lgl_scd
    movq    (%r12,%rbx,8), %rax
    movl    (%rax,%rbp,4), %ecx
    shrl    $1, %ecx
    movl    %ecx, (%rax,%rbp,4)
    incl    %ebp
    jmp     .Lgl_sc
.Lgl_scd:
    incl    %ebx
    jmp     .Lgl_sr
.Lgl_sd:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   gameOfLife, .-gameOfLife

    .section .note.GNU-stack,"",@progbits
