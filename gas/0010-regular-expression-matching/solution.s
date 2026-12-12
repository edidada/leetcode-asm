# LeetCode 10. Regular Expression Matching
# bool isMatch(char *s, char *p)
#
# 经典 DP：dp[i][j] 表示 s[0..i) 与 p[0..j) 是否匹配，表 21x21（题面 |s|,|p| <= 20）。
#   p[j-1] == '*'  : dp[i][j] = dp[i][j-2] || (dp[i-1][j] && (p[j-2]=='.' || p[j-2]==s[i-1]))
#   否则           : dp[i][j] = dp[i-1][j-1] && (p[j-1]=='.' || p[j-1]==s[i-1])
#
# System V AMD64 ABI: rdi = s, rsi = p

    .set W, 21

    .bss
    .align 8
.Ldp:
    .zero 512

    .text
    .globl isMatch
    .type isMatch, @function
isMatch:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # s
    movq    %rsi, %r13              # p
    xorl    %r14d, %r14d            # n = |s|
.Lls:
    cmpb    $0, (%r12,%r14)
    je      .Lls_done
    incl    %r14d
    jmp     .Lls
.Lls_done:
    xorl    %r15d, %r15d            # m = |p|
.Llp:
    cmpb    $0, (%r13,%r15)
    je      .Llp_done
    incl    %r15d
    jmp     .Llp
.Llp_done:

    leaq    .Ldp(%rip), %rbx
    movq    %rbx, %rdi
    xorl    %eax, %eax
    movl    $64, %ecx
    rep stosq

    movb    $1, (%rbx)

    movl    $1, %ecx                # 首行：空串对 p[0..j)
.Lz1:
    cmpl    %r15d, %ecx
    jg      .Lz1_done
    movslq  %ecx, %rax
    movzbl  -1(%r13,%rax,1), %edx
    cmpb    $42, %dl                # '*'
    jne     .Lz1_next
    cmpl    $2, %ecx
    jl      .Lz1_next
    movl    %ecx, %eax
    subl    $2, %eax
    movslq  %eax, %rax
    movzbl  (%rbx,%rax,1), %edx
    movslq  %ecx, %rax
    movb    %dl, (%rbx,%rax,1)
.Lz1_next:
    incl    %ecx
    jmp     .Lz1
.Lz1_done:

    movl    $1, %r8d                # i
.Li_loop:
    cmpl    %r14d, %r8d
    jg      .Li_done
    movl    $1, %ecx                # j
.Lj_loop:
    cmpl    %r15d, %ecx
    jg      .Lj_done

    movslq  %ecx, %rax
    movzbl  -1(%r13,%rax,1), %edx   # p[j-1]
    cmpb    $42, %dl
    je      .Lstar

    movl    %r8d, %eax              # dp[i-1][j-1]
    decl    %eax
    imull   $W, %eax, %eax
    addl    %ecx, %eax
    decl    %eax
    movslq  %eax, %rax
    cmpb    $0, (%rbx,%rax,1)
    je      .Lj_next
    cmpb    $46, %dl                # '.'
    je      .Lset1
    movl    %r8d, %eax
    decl    %eax
    movslq  %eax, %rax
    movzbl  (%r12,%rax,1), %r11d    # s[i-1]
    cmpl    %r11d, %edx
    jne     .Lj_next
    jmp     .Lset1

.Lstar:
    cmpl    $2, %ecx
    jl      .Lj_next
    movl    %r8d, %eax              # dp[i][j-2]
    imull   $W, %eax, %eax
    addl    %ecx, %eax
    subl    $2, %eax
    movslq  %eax, %rax
    cmpb    $0, (%rbx,%rax,1)
    jne     .Lset1
    movl    %r8d, %eax              # dp[i-1][j]
    decl    %eax
    imull   $W, %eax, %eax
    addl    %ecx, %eax
    movslq  %eax, %rax
    cmpb    $0, (%rbx,%rax,1)
    je      .Lj_next
    movslq  %ecx, %rax
    movzbl  -2(%r13,%rax,1), %edx   # p[j-2]
    cmpb    $46, %dl
    je      .Lset1
    movl    %r8d, %eax
    decl    %eax
    movslq  %eax, %rax
    movzbl  (%r12,%rax,1), %r11d    # s[i-1]
    cmpl    %r11d, %edx
    jne     .Lj_next

.Lset1:
    movl    %r8d, %eax
    imull   $W, %eax, %eax
    addl    %ecx, %eax
    movslq  %eax, %rax
    movb    $1, (%rbx,%rax,1)
.Lj_next:
    incl    %ecx
    jmp     .Lj_loop
.Lj_done:
    incl    %r8d
    jmp     .Li_loop
.Li_done:
    movl    %r14d, %eax
    imull   $W, %eax, %eax
    addl    %r15d, %eax
    movslq  %eax, %rax
    movzbl  (%rbx,%rax,1), %eax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size isMatch, .-isMatch

    .section .note.GNU-stack,"",@progbits
