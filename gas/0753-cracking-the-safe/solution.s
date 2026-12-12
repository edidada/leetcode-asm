# LeetCode 753. Cracking the Safe
# char *crackSafe(int n, int k)
#
# 结点 = n-1 位数字（共 k^(n-1) 个），边 = 追加一位得到的 n 位窗口（共 k^n 条）。
# 迭代 Hierholzer 走欧拉回路，回溯时记录入口数字，最后反转并前补 n 个 0。
#
# System V AMD64 ABI: edi = n, esi = k, 返回值 rax

    .text
    .globl  crackSafe
    .type   crackSafe, @function
crackSafe:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d             # n
    movl    %esi, %r13d             # k
    cmpl    $1, %r12d
    jne     .Lck_general
    # n == 1：0..k-1 直接拼接
    leaq    s_out(%rip), %rbx
    xorl    %ecx, %ecx
.Lck_one:
    cmpl    %r13d, %ecx
    jge     .Lck_one_done
    leal    48(%rcx), %eax          # '0'
    movslq  %ecx, %rdx
    movb    %al, (%rbx,%rdx)
    incl    %ecx
    jmp     .Lck_one
.Lck_one_done:
    movslq  %r13d, %rax
    movb    $0, (%rbx,%rax)
    movq    %rbx, %rax
    jmp     .Lck_ret

.Lck_general:
    movl    $1, %eax
    movl    %r12d, %ecx
.Lck_pw1:
    testl   %ecx, %ecx
    jz      .Lck_pw1d
    imull   %r13d, %eax
    decl    %ecx
    jmp     .Lck_pw1
.Lck_pw1d:
    movl    %eax, %r14d             # nodes = k^n
    movl    $1, %eax
    movl    %r12d, %ecx
    decl    %ecx
.Lck_pw2:
    testl   %ecx, %ecx
    jz      .Lck_pw2d
    imull   %r13d, %eax
    decl    %ecx
    jmp     .Lck_pw2
.Lck_pw2d:
    movl    %eax, %r15d             # p = k^(n-1)

    leaq    s_seen(%rip), %r10
    movq    %r10, %rdi
    xorl    %eax, %eax
    movl    %r14d, %ecx
    cld
    rep stosb
    movb    $1, (%r10)              # 窗口 0 已访问
    leaq    s_fnode(%rip), %rbp
    leaq    s_fd(%rip), %r8
    leaq    s_fed(%rip), %r9
    leaq    s_dig(%rip), %r11

    movl    $0, (%rbp)
    movl    $0, (%r8)
    movl    $0, (%r9)
    xorl    %ebx, %ebx              # ndig
    movl    $1, %edi                # sp

.Lck_dfs:
    testl   %edi, %edi
    jz      .Lck_emit
    movl    %edi, %ecx
    decl    %ecx                    # top
    movslq  %ecx, %rcx
    movl    (%r8,%rcx,4), %edx
    cmpl    %r13d, %edx
    jge     .Lck_pop
    movl    (%rbp,%rcx,4), %esi
    imull   %r13d, %esi
    addl    %edx, %esi              # w
    leal    1(%rdx), %eax
    movl    %eax, (%r8,%rcx,4)
    movslq  %esi, %rax
    cmpb    $0, (%r10,%rax)
    jne     .Lck_dfs
    movb    $1, (%r10,%rax)
    movl    %esi, %eax
    xorl    %edx, %edx
    divl    %r15d                   # edx = w %% p = 子结点
    movslq  %edi, %rcx
    movl    %edx, (%rbp,%rcx,4)
    movl    $0, (%r8,%rcx,4)
    movl    %esi, %ecx
    # 入口数字 = w %% k
    movl    %esi, %eax
    xorl    %edx, %edx
    divl    %r13d
    movslq  %edi, %rcx
    movl    %edx, (%r9,%rcx,4)
    incl    %edi
    jmp     .Lck_dfs
.Lck_pop:
    decl    %edi
    testl   %edi, %edi
    jz      .Lck_dfs
    movslq  %edi, %rcx
    movl    (%r9,%rcx,4), %edx
    movslq  %ebx, %rcx
    movl    %edx, (%r11,%rcx,4)
    incl    %ebx
    jmp     .Lck_dfs

.Lck_emit:
    leaq    s_out(%rip), %rsi
    xorl    %ecx, %ecx
.Lck_zeros:
    cmpl    %r12d, %ecx
    jge     .Lck_rev
    movb    $48, (%rsi,%rcx)        # '0'
    incl    %ecx
    jmp     .Lck_zeros
.Lck_rev:
    xorl    %ecx, %ecx              # i
.Lck_revloop:
    cmpl    %ebx, %ecx
    jge     .Lck_tail
    movl    %ebx, %eax
    decl    %eax
    subl    %ecx, %eax              # ndig-1-i
    movslq  %eax, %rdx
    movl    (%r11,%rdx,4), %eax
    addl    $48, %eax               # '0'
    movslq  %r12d, %rdx
    addl    %ecx, %edx
    movslq  %edx, %rdx
    movb    %al, (%rsi,%rdx)
    incl    %ecx
    jmp     .Lck_revloop
.Lck_tail:
    movl    %r12d, %eax
    addl    %ebx, %eax
    movslq  %eax, %rax
    movb    $0, (%rsi,%rax)
    movq    %rsi, %rax
.Lck_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    popq    %rbp
    ret
    .size   crackSafe, .-crackSafe

    .bss
    .align  8
s_seen:
    .zero   10002
s_fnode:
    .zero   40008
s_fd:
    .zero   40008
s_fed:
    .zero   40008
s_dig:
    .zero   40008
s_out:
    .zero   10010

    .section .note.GNU-stack,"",@progbits
