# LeetCode 71. Simplify Path
# char *simplifyPath(char *path)

    .bss
    .align 8
.Lsp_out:
    .zero 8192
.Lsp_lens:
    .zero 2048

    .text
    .globl simplifyPath
    .type simplifyPath, @function
simplifyPath:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx
    xorl    %r12d, %r12d
    xorl    %r13d, %r13d
    xorl    %r14d, %r14d
    leaq    .Lsp_out(%rip), %r15

.Lsp_loop:
    movslq  %r12d, %rax
    movzbl  (%rbx,%rax), %ecx
    testl   %ecx, %ecx
    jz      .Lsp_done
    cmpl    $47, %ecx
    jne     .Lsp_token
    incl    %r12d
    jmp     .Lsp_loop

.Lsp_token:
    movl    %r12d, %r8d
.Lsp_scan:
    movslq  %r8d, %rax
    movzbl  (%rbx,%rax), %ecx
    testl   %ecx, %ecx
    jz      .Lsp_scan_done
    cmpl    $47, %ecx
    je      .Lsp_scan_done
    incl    %r8d
    jmp     .Lsp_scan
.Lsp_scan_done:
    movl    %r8d, %r9d
    subl    %r12d, %r9d
    cmpl    $1, %r9d
    jne     .Lsp_notdot
    movslq  %r12d, %rax
    cmpb    $46, (%rbx,%rax)
    je      .Lsp_skip
.Lsp_notdot:
    cmpl    $2, %r9d
    jne     .Lsp_push
    movslq  %r12d, %rax
    cmpb    $46, (%rbx,%rax)
    jne     .Lsp_push
    cmpb    $46, 1(%rbx,%rax)
    jne     .Lsp_push
    testl   %r14d, %r14d
    jz      .Lsp_skip
    decl    %r14d
    testl   %r14d, %r14d
    jz      .Lsp_popzero
    leaq    .Lsp_lens(%rip), %rax
    movslq  %r14d, %rcx
    decq    %rcx
    movl    (%rax,%rcx,4), %r13d
    jmp     .Lsp_skip
.Lsp_popzero:
    xorl    %r13d, %r13d
    jmp     .Lsp_skip

.Lsp_push:
    movslq  %r13d, %rax
    movb    $47, (%r15,%rax)
    incl    %r13d
    movl    %r12d, %r10d
.Lsp_copy:
    cmpl    %r8d, %r10d
    jge     .Lsp_copy_done
    movslq  %r10d, %rax
    movzbl  (%rbx,%rax), %ecx
    movslq  %r13d, %rdx
    movb    %cl, (%r15,%rdx)
    incl    %r13d
    incl    %r10d
    jmp     .Lsp_copy
.Lsp_copy_done:
    leaq    .Lsp_lens(%rip), %rax
    movslq  %r14d, %rcx
    movl    %r13d, (%rax,%rcx,4)
    incl    %r14d

.Lsp_skip:
    movl    %r8d, %r12d
    jmp     .Lsp_loop

.Lsp_done:
    testl   %r13d, %r13d
    jnz     .Lsp_term
    movb    $47, (%r15)
    movl    $1, %r13d
.Lsp_term:
    movslq  %r13d, %rax
    movb    $0, (%r15,%rax)
    movl    %r13d, %edi
    incl    %edi
    call    malloc@PLT
    xorl    %ecx, %ecx
.Lsp_dup:
    cmpl    %r13d, %ecx
    jg      .Lsp_dup_done
    movslq  %ecx, %rdx
    movzbl  (%r15,%rdx), %esi
    movb    %sil, (%rax,%rdx)
    incl    %ecx
    jmp     .Lsp_dup
.Lsp_dup_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size simplifyPath, .-simplifyPath

    .section .note.GNU-stack,"",@progbits
