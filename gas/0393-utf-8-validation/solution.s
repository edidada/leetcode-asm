# LeetCode 393. UTF-8 Validation
# bool validUtf8(int *data, int dataSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  validUtf8
    .type   validUtf8, @function
validUtf8:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r12
    movl    %esi, %r13d
    xorl    %ebx, %ebx
.Lvu_loop:
    cmpl    %r13d, %ebx
    jge     .Lvu_yes
    movslq  %ebx, %rax
    movl    (%r12,%rax,4), %ecx
    cmpl    $0xff, %ecx
    jg      .Lvu_no
    cmpl    $0x80, %ecx
    jl      .Lvu_one
    movl    %ecx, %edx
    andl    $0xe0, %edx
    cmpl    $0xc0, %edx
    jne     .Lvu_try3
    movl    $1, %r8d
    jmp     .Lvu_cont
.Lvu_try3:
    movl    %ecx, %edx
    andl    $0xf0, %edx
    cmpl    $0xe0, %edx
    jne     .Lvu_try4
    movl    $2, %r8d
    jmp     .Lvu_cont
.Lvu_try4:
    movl    %ecx, %edx
    andl    $0xf8, %edx
    cmpl    $0xf0, %edx
    jne     .Lvu_no
    movl    $3, %r8d
.Lvu_cont:
    leal    (%rbx,%r8), %edx
    cmpl    %r13d, %edx
    jge     .Lvu_no
    movl    $1, %r9d
.Lvu_cl:
    cmpl    %r8d, %r9d
    jg      .Lvu_cl_done
    leal    (%rbx,%r9), %edx
    movslq  %edx, %rdx
    movl    (%r12,%rdx,4), %ecx
    andl    $0xc0, %ecx
    cmpl    $0x80, %ecx
    jne     .Lvu_no
    incl    %r9d
    jmp     .Lvu_cl
.Lvu_cl_done:
    addl    %r8d, %ebx
.Lvu_one:
    incl    %ebx
    jmp     .Lvu_loop
.Lvu_yes:
    movl    $1, %eax
    jmp     .Lvu_ret
.Lvu_no:
    xorl    %eax, %eax
.Lvu_ret:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   validUtf8, .-validUtf8

    .section .note.GNU-stack,"",@progbits