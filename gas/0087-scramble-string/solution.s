# LeetCode 87. Scramble String
# bool isScramble(char *s1, char *s2)

    .bss
    .align 8
.Lsc_s1:
    .zero 8
.Lsc_s2:
    .zero 8
.Lsc_memo:
    .zero 119164

    .text
# sc_solve(edi = i, esi = j, edx = len) -> eax
.Lsc_solve:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movl    %edi, %r12d
    movl    %esi, %r13d
    movl    %edx, %r14d

    movl    %r14d, %eax
    imull   $31, %eax, %eax
    addl    %r12d, %eax
    imull   $31, %eax, %eax
    addl    %r13d, %eax
    leaq    .Lsc_memo(%rip), %rbx
    movslq  %eax, %rcx
    movl    (%rbx,%rcx,4), %edx
    cmpl    $-1, %edx
    jne     .Lsc_ret_memo

    xorl    %r15d, %r15d
    cmpl    $1, %r14d
    jne     .Lsc_split

    movq    .Lsc_s1(%rip), %rax
    movslq  %r12d, %rcx
    movzbl  (%rax,%rcx), %edx
    movq    .Lsc_s2(%rip), %rax
    movslq  %r13d, %rcx
    movzbl  (%rax,%rcx), %eax
    cmpl    %eax, %edx
    jne     .Lsc_store
    movl    $1, %r15d
    jmp     .Lsc_store

.Lsc_split:
    movl    $1, %ebp
.Lsc_k:
    cmpl    %r14d, %ebp
    jge     .Lsc_store

    movl    %r12d, %edi
    movl    %r13d, %esi
    movl    %ebp, %edx
    call    .Lsc_solve
    testl   %eax, %eax
    jz      .Lsc_try2
    movl    %r12d, %edi
    addl    %ebp, %edi
    movl    %r13d, %esi
    addl    %ebp, %esi
    movl    %r14d, %edx
    subl    %ebp, %edx
    call    .Lsc_solve
    testl   %eax, %eax
    jnz     .Lsc_found
.Lsc_try2:
    movl    %r12d, %edi
    movl    %r13d, %esi
    addl    %r14d, %esi
    subl    %ebp, %esi
    movl    %ebp, %edx
    call    .Lsc_solve
    testl   %eax, %eax
    jz      .Lsc_k_next
    movl    %r12d, %edi
    addl    %ebp, %edi
    movl    %r13d, %esi
    movl    %r14d, %edx
    subl    %ebp, %edx
    call    .Lsc_solve
    testl   %eax, %eax
    jnz     .Lsc_found
.Lsc_k_next:
    incl    %ebp
    jmp     .Lsc_k

.Lsc_found:
    movl    $1, %r15d

.Lsc_store:
    movl    %r14d, %eax
    imull   $31, %eax, %eax
    addl    %r12d, %eax
    imull   $31, %eax, %eax
    addl    %r13d, %eax
    leaq    .Lsc_memo(%rip), %rbx
    movslq  %eax, %rcx
    movl    %r15d, (%rbx,%rcx,4)
    movl    %r15d, %eax
    jmp     .Lsc_done

.Lsc_ret_memo:
    movl    %edx, %eax

.Lsc_done:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .globl isScramble
    .type isScramble, @function
isScramble:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp

    movq    %rdi, .Lsc_s1(%rip)
    movq    %rsi, .Lsc_s2(%rip)

    leaq    .Lsc_memo(%rip), %rdi
    movl    $-1, %eax
    movl    $29791, %ecx
    rep stosl

    movq    .Lsc_s1(%rip), %rbx
    xorl    %r12d, %r12d
.Lsc_len:
    movslq  %r12d, %rax
    cmpb    $0, (%rbx,%rax)
    je      .Lsc_len_done
    incl    %r12d
    jmp     .Lsc_len
.Lsc_len_done:
    xorl    %edi, %edi
    xorl    %esi, %esi
    movl    %r12d, %edx
    call    .Lsc_solve

    testl   %eax, %eax
    setne   %al
    movzbl  %al, %eax

    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size isScramble, .-isScramble

    .section .note.GNU-stack,"",@progbits
