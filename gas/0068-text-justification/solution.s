# LeetCode 68. Text Justification
# char **fullJustify(char **words, int wordsSize, int maxWidth, int *returnSize)

    .bss
    .align 8
.Ltj_words:
    .zero 8
.Ltj_out:
    .zero 8
.Ltj_ret:
    .zero 8
.Ltj_n:
    .zero 4
.Ltj_w:
    .zero 4
.Ltj_i:
    .zero 4
.Ltj_end:
    .zero 4
.Ltj_k:
    .zero 4
.Ltj_chars:
    .zero 4
.Ltj_line:
    .zero 4
.Ltj_gaps:
    .zero 4
.Ltj_base:
    .zero 4
.Ltj_extra:
    .zero 4

    .text
# tj_copy: r9d = 词下标，r8d = 位置，rbx = 缓冲
.Ltj_copy:
    movq    .Ltj_words(%rip), %rsi
    movslq  %r9d, %rax
    movq    (%rsi,%rax,8), %rsi
    xorl    %ecx, %ecx
.Ltj_cw:
    movzbl  (%rsi,%rcx), %eax
    testb   %al, %al
    jz      .Ltj_cwd
    movslq  %r8d, %rdx
    movb    %al, (%rbx,%rdx)
    incl    %r8d
    incl    %ecx
    jmp     .Ltj_cw
.Ltj_cwd:
    ret

# tj_pad: edx = 空格数，r8d = 位置，rbx = 缓冲
.Ltj_pad:
    testl   %edx, %edx
    jle     .Ltj_pd
    movl    %edx, %ecx
.Ltj_pl:
    movslq  %r8d, %rax
    movb    $32, (%rbx,%rax)
    incl    %r8d
    decl    %ecx
    jnz     .Ltj_pl
.Ltj_pd:
    ret

    .globl fullJustify
    .type fullJustify, @function
fullJustify:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, .Ltj_words(%rip)
    movl    %esi, .Ltj_n(%rip)
    movl    %edx, .Ltj_w(%rip)
    movq    %rcx, .Ltj_ret(%rip)

    movl    %esi, %edi
    shll    $3, %edi
    testl   %edi, %edi
    jnz     .Ltj_a
    movl    $8, %edi
.Ltj_a:
    call    malloc@PLT
    movq    %rax, .Ltj_out(%rip)
    movl    $0, .Ltj_i(%rip)
    movl    $0, .Ltj_line(%rip)

.Ltj_outer:
    movl    .Ltj_i(%rip), %eax
    cmpl    .Ltj_n(%rip), %eax
    jge     .Ltj_fin
    movl    $0, .Ltj_chars(%rip)
    movl    %eax, %edx
.Ltj_cons:
    cmpl    .Ltj_n(%rip), %edx
    jge     .Ltj_consd
    movq    .Ltj_words(%rip), %rsi
    movslq  %edx, %rax
    movq    (%rsi,%rax,8), %rsi
    xorl    %ecx, %ecx
.Ltj_wl:
    movzbl  (%rsi,%rcx), %eax
    testb   %al, %al
    jz      .Ltj_wld
    incl    %ecx
    jmp     .Ltj_wl
.Ltj_wld:
    movl    .Ltj_chars(%rip), %eax
    addl    %ecx, %eax
    movl    %edx, %r8d
    subl    .Ltj_i(%rip), %r8d
    movl    %eax, %r11d
    addl    %r8d, %r11d
    cmpl    .Ltj_w(%rip), %r11d
    jg      .Ltj_consd
    movl    %eax, .Ltj_chars(%rip)
    incl    %edx
    jmp     .Ltj_cons
.Ltj_consd:
    movl    %edx, .Ltj_end(%rip)
    movl    %edx, %eax
    subl    .Ltj_i(%rip), %eax
    movl    %eax, .Ltj_k(%rip)

    movl    .Ltj_w(%rip), %edi
    incl    %edi
    call    malloc@PLT
    movq    %rax, %rbx

    movl    .Ltj_end(%rip), %eax
    cmpl    .Ltj_n(%rip), %eax
    je      .Ltj_left
    cmpl    $1, .Ltj_k(%rip)
    je      .Ltj_left

    movl    .Ltj_w(%rip), %eax
    subl    .Ltj_chars(%rip), %eax
    movl    .Ltj_k(%rip), %ecx
    decl    %ecx
    movl    %ecx, .Ltj_gaps(%rip)
    xorl    %edx, %edx
    divl    %ecx
    movl    %eax, .Ltj_base(%rip)
    movl    %edx, .Ltj_extra(%rip)

    xorl    %r8d, %r8d
    movl    .Ltj_i(%rip), %r9d
.Ltj_jl:
    cmpl    .Ltj_end(%rip), %r9d
    jge     .Ltj_jfin
    call    .Ltj_copy
    movl    .Ltj_end(%rip), %eax
    decl    %eax
    cmpl    %eax, %r9d
    jge     .Ltj_jn
    movl    .Ltj_base(%rip), %edx
    movl    %r9d, %ecx
    subl    .Ltj_i(%rip), %ecx
    cmpl    .Ltj_extra(%rip), %ecx
    jge     .Ltj_noadd
    incl    %edx
.Ltj_noadd:
    call    .Ltj_pad
.Ltj_jn:
    incl    %r9d
    jmp     .Ltj_jl
.Ltj_jfin:
    movslq  %r8d, %rax
    movb    $0, (%rbx,%rax)
    jmp     .Ltj_store

.Ltj_left:
    xorl    %r8d, %r8d
    movl    .Ltj_i(%rip), %r9d
.Ltj_ll:
    cmpl    .Ltj_end(%rip), %r9d
    jge     .Ltj_lpad
    call    .Ltj_copy
    movl    .Ltj_end(%rip), %eax
    decl    %eax
    cmpl    %eax, %r9d
    jge     .Ltj_ln
    movl    $1, %edx
    call    .Ltj_pad
.Ltj_ln:
    incl    %r9d
    jmp     .Ltj_ll
.Ltj_lpad:
    cmpl    $1, .Ltj_k(%rip)
    jne     .Ltj_dopad
    movl    .Ltj_end(%rip), %eax
    cmpl    .Ltj_n(%rip), %eax
    je      .Ltj_dopad
    jmp     .Ltj_padskip
.Ltj_dopad:
    movl    .Ltj_w(%rip), %edx
    subl    %r8d, %edx
    call    .Ltj_pad
.Ltj_padskip:
    movslq  %r8d, %rax
    movb    $0, (%rbx,%rax)

.Ltj_store:
    movq    .Ltj_out(%rip), %rdx
    movl    .Ltj_line(%rip), %ecx
    movslq  %ecx, %rcx
    movq    %rbx, (%rdx,%rcx,8)
    incl    .Ltj_line(%rip)
    movl    .Ltj_end(%rip), %eax
    movl    %eax, .Ltj_i(%rip)
    jmp     .Ltj_outer

.Ltj_fin:
    movl    .Ltj_line(%rip), %eax
    movq    .Ltj_ret(%rip), %rcx
    movl    %eax, (%rcx)
    movq    .Ltj_out(%rip), %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size fullJustify, .-fullJustify

    .section .note.GNU-stack,"",@progbits


