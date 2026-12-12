# LeetCode 118. Pascal's Triangle
# int **generate(int numRows, int *returnSize, int **returnColumnSizes)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  generate
    .type   generate, @function
generate:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp
    movl    %edi, %r14d             # numRows
    movq    %rsi, %r12
    movq    %rdx, %r13

    movl    %r14d, %edi
    shll    $3, %edi
    call    malloc@PLT
    movq    %rax, %r15

    movl    %r14d, %edi
    shll    $2, %edi
    call    malloc@PLT
    movq    %rax, %rbx

    xorl    %ebp, %ebp
.Lr118_rows:
    cmpl    %r14d, %ebp
    jge     .Lr118_done
    leal    1(%ebp), %edi
    shll    $2, %edi
    call    malloc@PLT

    movslq  %ebp, %rcx
    movq    %rax, (%r15,%rcx,8)
    leal    1(%ebp), %edx
    movl    %edx, (%rbx,%rcx,4)
    movl    $1, (%rax)
    movl    $1, (%rax,%rcx,4)

    testl   %ebp, %ebp
    jz      .Lr118_rowdone
    movslq  %ebp, %r11
    movq    -8(%r15,%r11,8), %r11
    movl    $1, %r8d
.Lr118_jl:
    cmpl    %ebp, %r8d
    jge     .Lr118_rowdone
    movslq  %r8d, %r9
    movl    (%r11,%r9,4), %edx
    addl    -4(%r11,%r9,4), %edx
    movl    %edx, (%rax,%r9,4)
    incl    %r8d
    jmp     .Lr118_jl
.Lr118_rowdone:
    incl    %ebp
    jmp     .Lr118_rows

.Lr118_done:
    movl    %r14d, (%r12)
    movq    %rbx, (%r13)
    movq    %r15, %rax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   generate, .-generate

    .section .note.GNU-stack,"",@progbits
