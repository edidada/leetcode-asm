# LeetCode 76. Minimum Window Substring
# char *minWindow(char *s, char *t)

    .bss
    .align 8
.Lmw_need:
    .zero 1024
.Lmw_have:
    .zero 1024
.Lmw_required:
    .zero 4

    .text
    .globl minWindow
    .type minWindow, @function
minWindow:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $24, %rsp

    movq    %rdi, %r12
    movq    %rsi, %r13

    leaq    .Lmw_need(%rip), %rdi
    xorl    %eax, %eax
    movl    $256, %ecx
    rep stosl
    leaq    .Lmw_have(%rip), %rdi
    xorl    %eax, %eax
    movl    $256, %ecx
    rep stosl
    movl    $0, .Lmw_required(%rip)

    xorl    %ecx, %ecx
.Lmw_tl:
    movslq  %ecx, %rax
    movzbl  (%r13,%rax), %edx
    testb   %dl, %dl
    jz      .Lmw_tld
    movslq  %edx, %rdx
    leaq    .Lmw_need(%rip), %rsi
    movl    (%rsi,%rdx,4), %eax
    incl    %eax
    movl    %eax, (%rsi,%rdx,4)
    cmpl    $1, %eax
    jne     .Lmw_tn
    incl    .Lmw_required(%rip)
.Lmw_tn:
    incl    %ecx
    jmp     .Lmw_tl
.Lmw_tld:
    xorl    %ecx, %ecx
.Lmw_sl:
    movslq  %ecx, %rax
    cmpb    $0, (%r12,%rax)
    je      .Lmw_sld
    incl    %ecx
    jmp     .Lmw_sl
.Lmw_sld:
    movl    %ecx, 4(%rsp)

    xorl    %ebx, %ebx
    xorl    %r14d, %r14d
    movl    $0x7fffffff, %r15d
    movl    $0, (%rsp)
    xorl    %ebp, %ebp
.Lmw_rl:
    cmpl    4(%rsp), %ebp
    jge     .Lmw_sweep_done
    movslq  %ebp, %rax
    movzbl  (%r12,%rax), %edx
    leaq    .Lmw_need(%rip), %rsi
    movslq  %edx, %rdx
    movl    (%rsi,%rdx,4), %eax
    testl   %eax, %eax
    jz      .Lmw_adv
    leaq    .Lmw_have(%rip), %rdi
    movl    (%rdi,%rdx,4), %ecx
    incl    %ecx
    movl    %ecx, (%rdi,%rdx,4)
    cmpl    %eax, %ecx
    jne     .Lmw_adv
    incl    %ebx
.Lmw_adv:
.Lmw_wh:
    movl    .Lmw_required(%rip), %eax
    cmpl    %eax, %ebx
    jne     .Lmw_nxt
    movl    %ebp, %eax
    subl    %r14d, %eax
    incl    %eax
    cmpl    %r15d, %eax
    jge     .Lmw_shr
    movl    %eax, %r15d
    movl    %r14d, (%rsp)
.Lmw_shr:
    movslq  %r14d, %rax
    movzbl  (%r12,%rax), %edx
    leaq    .Lmw_need(%rip), %rsi
    movslq  %edx, %rdx
    movl    (%rsi,%rdx,4), %ecx
    testl   %ecx, %ecx
    jz      .Lmw_ladv
    leaq    .Lmw_have(%rip), %rdi
    movl    (%rdi,%rdx,4), %eax
    cmpl    %ecx, %eax
    jne     .Lmw_ldec
    decl    %ebx
.Lmw_ldec:
    decl    (%rdi,%rdx,4)
.Lmw_ladv:
    incl    %r14d
    jmp     .Lmw_wh
.Lmw_nxt:
    incl    %ebp
    jmp     .Lmw_rl

.Lmw_sweep_done:
    cmpl    $0x7fffffff, %r15d
    jne     .Lmw_found
    movl    $1, %edi
    call    malloc@PLT
    movb    $0, (%rax)
    jmp     .Lmw_out
.Lmw_found:
    movl    %r15d, %edi
    incl    %edi
    call    malloc@PLT
    movq    %rax, %rdi
    movl    (%rsp), %ecx
    xorl    %edx, %edx
.Lmw_cp:
    cmpl    %r15d, %edx
    jge     .Lmw_cpd
    movl    %ecx, %eax
    addl    %edx, %eax
    movslq  %eax, %rax
    movzbl  (%r12,%rax), %esi
    movslq  %edx, %rax
    movb    %sil, (%rdi,%rax)
    incl    %edx
    jmp     .Lmw_cp
.Lmw_cpd:
    movslq  %r15d, %rax
    movb    $0, (%rdi,%rax)
    movq    %rdi, %rax
.Lmw_out:
    addq    $24, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size minWindow, .-minWindow

    .section .note.GNU-stack,"",@progbits
