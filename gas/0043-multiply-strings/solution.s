# LeetCode 43. Multiply Strings
# char *multiply(char *num1, char *num2)

    .bss
    .align 8
.Lmb_res:
    .zero 2048

    .text
    .globl multiply
    .type multiply, @function
multiply:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $16, %rsp

    movq    %rdi, %r12
    movq    %rsi, %r13

    xorl    %r14d, %r14d
.Lmb_len1:
    movslq  %r14d, %rax
    cmpb    $0, (%r12,%rax)
    je      .Lmb_len1_done
    incl    %r14d
    jmp     .Lmb_len1
.Lmb_len1_done:
    xorl    %r15d, %r15d
.Lmb_len2:
    movslq  %r15d, %rax
    cmpb    $0, (%r13,%rax)
    je      .Lmb_len2_done
    incl    %r15d
    jmp     .Lmb_len2
.Lmb_len2_done:
    leaq    .Lmb_res(%rip), %rdi
    xorl    %eax, %eax
    movl    $512, %ecx
    rep stosl

    movl    %r14d, %r8d
    decl    %r8d
.Lmb_i:
    testl   %r8d, %r8d
    js      .Lmb_carry
    movslq  %r8d, %rax
    movzbl  (%r12,%rax), %ebx
    subl    $48, %ebx
    movl    %r15d, %r9d
    decl    %r9d
.Lmb_j:
    testl   %r9d, %r9d
    js      .Lmb_inext
    movslq  %r9d, %rax
    movzbl  (%r13,%rax), %ecx
    subl    $48, %ecx
    movl    %ebx, %eax
    imull   %ecx, %eax
    movl    %r8d, %edx
    addl    %r9d, %edx
    incl    %edx
    movslq  %edx, %rdx
    leaq    .Lmb_res(%rip), %rsi
    addl    %eax, (%rsi,%rdx,4)
    decl    %r9d
    jmp     .Lmb_j
.Lmb_inext:
    decl    %r8d
    jmp     .Lmb_i

.Lmb_carry:
    movl    %r14d, %ecx
    addl    %r15d, %ecx
    decl    %ecx
.Lmb_cl:
    testl   %ecx, %ecx
    jle     .Lmb_ff
    movl    %ecx, %r9d
    movslq  %r9d, %rax
    leaq    .Lmb_res(%rip), %rsi
    movl    (%rsi,%rax,4), %eax
    xorl    %edx, %edx
    movl    $10, %r10d
    divl    %r10d
    movslq  %r9d, %rcx
    movl    %edx, (%rsi,%rcx,4)
    decl    %r9d
    movslq  %r9d, %rcx
    addl    %eax, (%rsi,%rcx,4)
    movl    %r9d, %ecx
    jmp     .Lmb_cl

.Lmb_ff:
    movl    %r14d, %ecx
    addl    %r15d, %ecx
    xorl    %r8d, %r8d
.Lmb_ffl:
    cmpl    %ecx, %r8d
    jge     .Lmb_zero
    leaq    .Lmb_res(%rip), %rsi
    movslq  %r8d, %rax
    cmpl    $0, (%rsi,%rax,4)
    jne     .Lmb_build
    incl    %r8d
    jmp     .Lmb_ffl
.Lmb_build:
    movl    %ecx, %r9d
    subl    %r8d, %r9d
    movl    %r8d, (%rsp)
    movl    %r9d, 4(%rsp)
    movl    %r9d, %edi
    incl    %edi
    call    malloc@PLT
    movq    %rax, %rbx
    movl    (%rsp), %r8d
    movl    4(%rsp), %r9d
    xorl    %r10d, %r10d
.Lmb_bl:
    cmpl    %r9d, %r10d
    jge     .Lmb_bl_done
    movl    %r8d, %eax
    addl    %r10d, %eax
    movslq  %eax, %rax
    leaq    .Lmb_res(%rip), %rsi
    movl    (%rsi,%rax,4), %edx
    addl    $48, %edx
    movslq  %r10d, %rax
    movb    %dl, (%rbx,%rax)
    incl    %r10d
    jmp     .Lmb_bl
.Lmb_bl_done:
    movslq  %r9d, %rax
    movb    $0, (%rbx,%rax)
    movq    %rbx, %rax
    jmp     .Lmb_out

.Lmb_zero:
    movl    $2, %edi
    call    malloc@PLT
    movw    $48, (%rax)

.Lmb_out:
    addq    $16, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size multiply, .-multiply

    .section .note.GNU-stack,"",@progbits

