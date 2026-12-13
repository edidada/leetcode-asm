# LeetCode 733. Flood Fill
# int **floodFill(int **image, int imageSize, int *imageColSize, int sr, int sc,
#                 int color, int *returnSize, int **returnColumnSizes)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
q733:
    .zero 2*3000*4

    .text
    .globl  floodFill
    .type   floodFill, @function
floodFill:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    movl    %ecx, %ebx
    movl    %r8d, %ebp
    movl    %r9d, %r15d
    movq    (%r12,%rbx,8), %rax
    movl    (%rax,%rbp,4), %r10d
    cmpl    %r15d, %r10d
    je      .Lff_ret
    leaq    q733(%rip), %r8
    xorl    %r9d, %r9d
    movl    %ebx, (%r8)
    movl    %ebp, 4(%r8)
    movl    $1, %r11d
    movq    (%r12,%rbx,8), %rax
    movl    %r15d, (%rax,%rbp,4)
.Lff_bfs:
    cmpl    %r11d, %r9d
    jge     .Lff_ret
    movl    (%r8,%r9,8), %ebx
    movl    4(%r8,%r9,8), %ebp
    incl    %r9d
    leal    -1(%rbx), %edi
    movl    %ebp, %esi
    call    .Lff_try
    leal    1(%rbx), %edi
    movl    %ebp, %esi
    call    .Lff_try
    movl    %ebx, %edi
    leal    -1(%rbp), %esi
    call    .Lff_try
    movl    %ebx, %edi
    leal    1(%rbp), %esi
    call    .Lff_try
    jmp     .Lff_bfs
.Lff_try:
    testl   %edi, %edi
    js      .Lff_no
    cmpl    %r13d, %edi
    jge     .Lff_no
    testl   %esi, %esi
    js      .Lff_no
    movl    (%r14,%rdi,4), %ecx
    cmpl    %ecx, %esi
    jge     .Lff_no
    movq    (%r12,%rdi,8), %rax
    cmpl    %r10d, (%rax,%rsi,4)
    jne     .Lff_no
    movl    %r15d, (%rax,%rsi,4)
    movl    %edi, (%r8,%r11,8)
    movl    %esi, 4(%r8,%r11,8)
    incl    %r11d
.Lff_no:
    ret
.Lff_ret:
    movq    56(%rsp), %rcx
    movl    %r13d, (%rcx)
    movq    64(%rsp), %rcx
    movq    %r14, (%rcx)
    movq    %r12, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   floodFill, .-floodFill

    .section .note.GNU-stack,"",@progbits
