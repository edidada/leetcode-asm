# LeetCode 44. Wildcard Matching
# bool isMatch(char *s, char *p)

    .bss
    .align 8
.Lwm_a:
    .zero 2048
.Lwm_b:
    .zero 2048

    .text
    .globl isMatch
    .type isMatch, @function
isMatch:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12
    movq    %rsi, %r13

    xorl    %r14d, %r14d
.Lwm_ls:
    movslq  %r14d, %rax
    cmpb    $0, (%r12,%rax)
    je      .Lwm_ls_done
    incl    %r14d
    jmp     .Lwm_ls
.Lwm_ls_done:
    xorl    %r15d, %r15d
.Lwm_lp:
    movslq  %r15d, %rax
    cmpb    $0, (%r13,%rax)
    je      .Lwm_lp_done
    incl    %r15d
    jmp     .Lwm_lp
.Lwm_lp_done:
    leaq    .Lwm_a(%rip), %r8
    leaq    .Lwm_b(%rip), %r9

    movb    $1, (%r8)
    movl    $1, %ecx
.Lwm_init:
    cmpl    %r15d, %ecx
    jg      .Lwm_init_done
    movslq  %ecx, %rax
    movzbl  -1(%r13,%rax), %edx
    cmpl    $42, %edx
    jne     .Lwm_init_zero
    cmpb    $0, -1(%r8,%rax)
    je      .Lwm_init_zero
    movb    $1, (%r8,%rax)
    incl    %ecx
    jmp     .Lwm_init
.Lwm_init_zero:
    movslq  %ecx, %rax
    movb    $0, (%r8,%rax)
    incl    %ecx
    jmp     .Lwm_init
.Lwm_init_done:
    xorl    %r10d, %r10d
.Lwm_i:
    cmpl    %r14d, %r10d
    jge     .Lwm_res
    movb    $0, (%r9)
    movl    $1, %ecx
.Lwm_j:
    cmpl    %r15d, %ecx
    jg      .Lwm_row_done
    movslq  %ecx, %rax
    movzbl  -1(%r13,%rax), %edx
    cmpl    $42, %edx
    je      .Lwm_star
    cmpl    $63, %edx
    je      .Lwm_single
    movslq  %r10d, %rax
    movzbl  -1(%r12,%rax), %ebx
    cmpl    %ebx, %edx
    jne     .Lwm_zero
.Lwm_single:
    movslq  %ecx, %rax
    movzbl  -1(%r8,%rax), %ebx
    movb    %bl, (%r9,%rax)
    incl    %ecx
    jmp     .Lwm_j
.Lwm_star:
    movslq  %ecx, %rax
    movzbl  -1(%r9,%rax), %ebx
    movzbl  (%r8,%rax), %edx
    orl     %edx, %ebx
    testl   %ebx, %ebx
    jz      .Lwm_zero
    movb    $1, (%r9,%rax)
    incl    %ecx
    jmp     .Lwm_j
.Lwm_zero:
    movslq  %ecx, %rax
    movb    $0, (%r9,%rax)
    incl    %ecx
    jmp     .Lwm_j
.Lwm_row_done:
    movq    %r8, %rax
    movq    %r9, %r8
    movq    %rax, %r9
    incl    %r10d
    jmp     .Lwm_i

.Lwm_res:
    movslq  %r15d, %rax
    movzbl  (%r8,%rax), %eax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size isMatch, .-isMatch

    .section .note.GNU-stack,"",@progbits
