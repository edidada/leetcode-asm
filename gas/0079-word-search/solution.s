# LeetCode 79. Word Search
# bool exist(char **board, int boardSize, int *boardColSize, char *word)

    .section .rodata
.Lws_dirs:
    .byte -1,0, 1,0, 0,-1, 0,1

    .bss
    .align 8
.Lws_rows:
    .zero 4
.Lws_cols:
    .zero 4
.Lws_len:
    .zero 4
.Lws_word:
    .zero 8
.Lws_board:
    .zero 8

    .text
# ws_dfs(edi = r, esi = c, edx = idx)
.Lws_dfs:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d
    movl    %esi, %r13d
    movl    %edx, %r14d

    movq    .Lws_board(%rip), %rax
    movslq  %r12d, %rcx
    movq    (%rax,%rcx,8), %rdx
    movslq  %r13d, %rcx
    movzbl  (%rdx,%rcx), %eax
    movq    .Lws_word(%rip), %rdx
    movslq  %r14d, %rcx
    movzbl  (%rdx,%rcx), %ebx
    cmpl    %ebx, %eax
    jne     .Lws_fail

    movl    %r14d, %ecx
    incl    %ecx
    cmpl    .Lws_len(%rip), %ecx
    jne     .Lws_go
    movl    $1, %eax
    jmp     .Lws_done

.Lws_go:
    movq    .Lws_board(%rip), %rax
    movslq  %r12d, %rcx
    movq    (%rax,%rcx,8), %rdx
    movslq  %r13d, %rcx
    movb    $0, (%rdx,%rcx)

    xorl    %r15d, %r15d
.Lws_dir:
    cmpl    $4, %r15d
    jge     .Lws_nofound
    leaq    .Lws_dirs(%rip), %rax
    movslq  %r15d, %rcx
    movsbl  (%rax,%rcx,2), %edx
    movsbl  1(%rax,%rcx,2), %esi
    movl    %r12d, %edi
    addl    %edx, %edi
    js      .Lws_next
    cmpl    .Lws_rows(%rip), %edi
    jge     .Lws_next
    movl    %r13d, %edx
    addl    %esi, %edx
    js      .Lws_next
    cmpl    .Lws_cols(%rip), %edx
    jge     .Lws_next
    movl    %edx, %esi
    movl    %r14d, %edx
    incl    %edx
    call    .Lws_dfs
    testl   %eax, %eax
    jnz     .Lws_okfound
.Lws_next:
    incl    %r15d
    jmp     .Lws_dir

.Lws_okfound:
    movq    .Lws_board(%rip), %rax
    movslq  %r12d, %rcx
    movq    (%rax,%rcx,8), %rdx
    movslq  %r13d, %rcx
    movb    %bl, (%rdx,%rcx)
    movl    $1, %eax
    jmp     .Lws_done

.Lws_nofound:
    movq    .Lws_board(%rip), %rax
    movslq  %r12d, %rcx
    movq    (%rax,%rcx,8), %rdx
    movslq  %r13d, %rcx
    movb    %bl, (%rdx,%rcx)
    xorl    %eax, %eax
    jmp     .Lws_done

.Lws_fail:
    xorl    %eax, %eax

.Lws_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .globl exist
    .type exist, @function
exist:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, .Lws_board(%rip)
    movl    %esi, .Lws_rows(%rip)
    movl    (%rdx), %eax
    movl    %eax, .Lws_cols(%rip)
    movq    %rcx, .Lws_word(%rip)

    xorl    %eax, %eax
.Lwe_wlen:
    movslq  %eax, %r8
    cmpb    $0, (%rcx,%r8)
    je      .Lwe_wlen_done
    incl    %eax
    jmp     .Lwe_wlen
.Lwe_wlen_done:
    movl    %eax, .Lws_len(%rip)
    testl   %eax, %eax
    jz      .Lwe_false

    xorl    %r12d, %r12d
.Lwe_row:
    cmpl    .Lws_rows(%rip), %r12d
    jge     .Lwe_false
    xorl    %r13d, %r13d
.Lwe_col:
    cmpl    .Lws_cols(%rip), %r13d
    jge     .Lwe_row_next
    movl    %r12d, %edi
    movl    %r13d, %esi
    xorl    %edx, %edx
    call    .Lws_dfs
    testl   %eax, %eax
    jnz     .Lwe_true
    incl    %r13d
    jmp     .Lwe_col
.Lwe_row_next:
    incl    %r12d
    jmp     .Lwe_row

.Lwe_true:
    movl    $1, %eax
    jmp     .Lwe_out
.Lwe_false:
    xorl    %eax, %eax
.Lwe_out:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size exist, .-exist

    .section .note.GNU-stack,"",@progbits
