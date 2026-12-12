# LeetCode 44. Wildcard Matching
# bool isMatch(char *s, char *p)
# 单行 DP，从左到右扫并用 saved 保存上一行 dp[j-1]

    .bss
    .align 8
.Lwm_dp:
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
    leaq    .Lwm_dp(%rip), %rdi
    movb    $1, (%rdi)
    movl    $1, %r9d
.Lwm_init:
    cmpl    %r15d, %r9d
    jg      .Lwm_init_done
    movslq  %r9d, %rax
    movzbl  -1(%r13,%rax), %edx
    cmpl    $42, %edx
    jne     .Lwm_iz
    cmpb    $0, -1(%rdi,%rax)
    je      .Lwm_iz
    movb    $1, (%rdi,%rax)
    incl    %r9d
    jmp     .Lwm_init
.Lwm_iz:
    movb    $0, (%rdi,%rax)
    incl    %r9d
    jmp     .Lwm_init
.Lwm_init_done:
    movl    $1, %r9d
.Lwm_i:
    cmpl    %r14d, %r9d
    jg      .Lwm_res
    leaq    .Lwm_dp(%rip), %rdi
    movzbl  (%rdi), %r11d
    movb    $0, (%rdi)
    movl    $1, %r10d
.Lwm_j:
    cmpl    %r15d, %r10d
    jg      .Lwm_row_done
    movslq  %r10d, %rax
    movzbl  (%rdi,%rax), %ebx
    movzbl  -1(%r13,%rax), %edx
    cmpl    $42, %edx
    je      .Lwm_star
    cmpl    $63, %edx
    je      .Lwm_single
    movslq  %r9d, %rcx
    movzbl  -1(%r12,%rcx), %ecx
    cmpl    %ecx, %edx
    jne     .Lwm_zero
.Lwm_single:
    movb    %r11b, (%rdi,%rax)
    movl    %ebx, %r11d
    incl    %r10d
    jmp     .Lwm_j
.Lwm_star:
    movzbl  (%rdi,%rax), %ecx
    movzbl  -1(%rdi,%rax), %edx
    orl     %edx, %ecx
    testl   %ecx, %ecx
    jz      .Lwm_szero
    movb    $1, (%rdi,%rax)
    jmp     .Lwm_snext
.Lwm_szero:
    movb    $0, (%rdi,%rax)
.Lwm_snext:
    movl    %ebx, %r11d
    incl    %r10d
    jmp     .Lwm_j
.Lwm_zero:
    movb    $0, (%rdi,%rax)
    movl    %ebx, %r11d
    incl    %r10d
    jmp     .Lwm_j
.Lwm_row_done:
    incl    %r9d
    jmp     .Lwm_i

.Lwm_res:
    leaq    .Lwm_dp(%rip), %rdi
    movslq  %r15d, %rax
    movzbl  (%rdi,%rax), %eax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size isMatch, .-isMatch

    .section .note.GNU-stack,"",@progbits
