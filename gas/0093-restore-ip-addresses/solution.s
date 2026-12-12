# LeetCode 93. Restore IP Addresses
# char **restoreIpAddresses(char *s, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  restoreIpAddresses
    .type   restoreIpAddresses, @function
restoreIpAddresses:
    pushq   %rbx
    pushq   %r12
    subq    $8, %rsp
    movq    %rdi, s93_s(%rip)
    movq    %rsi, %r12

    xorl    %ecx, %ecx
.Lr93_sl:
    movq    s93_s(%rip), %rax
    movslq  %ecx, %rdx
    cmpb    $0, (%rax,%rdx)
    je      .Lr93_sld
    incl    %ecx
    jmp     .Lr93_sl
.Lr93_sld:
    movl    %ecx, s93_len(%rip)
    movl    $0, s93_cnt(%rip)
    movl    $0, s93_clen(%rip)
    xorl    %edi, %edi
    xorl    %esi, %esi
    call    .Lr93_rec

    movl    s93_cnt(%rip), %eax
    movl    %eax, (%r12)
    leaq    s93_res(%rip), %rax
    addq    $8, %rsp
    popq    %r12
    popq    %rbx
    ret
    .size   restoreIpAddresses, .-restoreIpAddresses

# void Lr93_rec(int pos, int part)
.Lr93_rec:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edi, %r12d             # pos
    movl    %esi, %r13d             # part
    movl    s93_clen(%rip), %r15d

    cmpl    $4, %r13d
    jne     .Lr93_nend
    cmpl    s93_len(%rip), %r12d
    jne     .Lr93_ret
    leaq    s93_cur(%rip), %rax
    movslq  %r15d, %rcx
    movb    `$0, (%rax,%rcx)
    movl    s93_cnt(%rip), %eax
    imull   $24, %eax, %eax
    movslq  %eax, %rax
    leaq    s93_buf(%rip), %rdi
    addq    %rax, %rdi
    leaq    s93_cur(%rip), %rsi
    movl    %r15d, %ecx
    incl    %ecx
    rep movsb

    movl    s93_cnt(%rip), %eax
    imull   $24, %eax, %edx
    leaq    s93_buf(%rip), %rcx
    movslq  %edx, %rdx
    addq    %rdx, %rcx
    leaq    s93_res(%rip), %rdx
    movslq  %eax, %rax
    movq    %rcx, (%rdx,%rax,8)
    incl    %eax
    movl    %eax, s93_cnt(%rip)
    jmp     .Lr93_ret

.Lr93_nend:
    movl    s93_len(%rip), %r8d
    subl    %r12d, %r8d
    movl    $4, %r9d
    subl    %r13d, %r9d
    cmpl    %r9d, %r8d
    jl      .Lr93_ret
    leal    (%r9d,%r9d,2), %eax
    cmpl    %eax, %r8d
    jg      .Lr93_ret

    movl    $1, %r14d
.Lr93_digit:
    cmpl    $3, %r14d
    jg      .Lr93_ret
    leal    (%r12d,%r14d), %eax
    cmpl    s93_len(%rip), %eax
    jg      .Lr93_ret
    cmpl    $1, %r14d
    jle     .Lr93_value
    movq    s93_s(%rip), %rcx
    movslq  %r12d, %rax
    cmpb    $48, (%rcx,%rax)
    je      .Lr93_nextk
.Lr93_value:
    xorl    %ebx, %ebx
    xorl    %r8d, %r8d
.Lr93_vloop:
    cmpl    %r14d, %r8d
    jge     .Lr93_vdone
    imull   $10, %ebx, %ebx
    movq    s93_s(%rip), %rcx
    movl    %r12d, %eax
    addl    %r8d, %eax
    movslq  %eax, %rax
    movzbl  (%rcx,%rax), %edx
    subl    $48, %edx
    addl    %edx, %ebx
    incl    %r8d
    jmp     .Lr93_vloop
.Lr93_vdone:
    cmpl    $255, %ebx
    jg      .Lr93_ret

    xorl    %r8d, %r8d
.Lr93_al:
    cmpl    %r14d, %r8d
    jge     .Lr93_ald
    movq    s93_s(%rip), %rcx
    movl    %r12d, %eax
    addl    %r8d, %eax
    movslq  %eax, %rax
    movzbl  (%rcx,%rax), %edx
    movl    s93_clen(%rip), %eax
    leaq    s93_cur(%rip), %rcx
    movslq  %eax, %rax
    movb    %dl, (%rcx,%rax)
    incl    %eax
    movl    %eax, s93_clen(%rip)
    incl    %r8d
    jmp     .Lr93_al
.Lr93_ald:
    cmpl    $3, %r13d
    jge     .Lr93_nodot
    movl    s93_clen(%rip), %eax
    leaq    s93_cur(%rip), %rcx
    movslq  %eax, %rdx
    movb    $46, (%rcx,%rdx)
    incl    %eax
    movl    %eax, s93_clen(%rip)
.Lr93_nodot:
    leal    (%r12d,%r14d), %edi
    leal    1(%r13d), %esi
    call    .Lr93_rec
    movl    s93_clen(%rip), %eax
    subl    %r14d, %eax
    cmpl    $3, %r13d
    jge     .Lr93_nodot2
    decl    %eax
.Lr93_nodot2:
    movl    %eax, s93_clen(%rip)
.Lr93_nextk:
    incl    %r14d
    jmp     .Lr93_digit

.Lr93_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret

    .bss
    .align  8
s93_s:
    .zero   8
s93_len:
    .zero   4
s93_cnt:
    .zero   4
s93_clen:
    .zero   4
s93_cur:
    .zero   24
s93_buf:
    .zero   64*24
s93_res:
    .zero   64*8

    .section .note.GNU-stack,"",@progbits
