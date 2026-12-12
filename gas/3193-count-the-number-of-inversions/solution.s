# LeetCode 3193. Count the Number of Inversions
# int numberOfPermutations(int n, int **requirements, int requirementsSize,
#                          int *requirementsColSize)
# rq[i] 记录前缀长度为 i+1 时的逆序对上限，-1 表示无约束。
# 逐行计算「长度为 len 的排列恰好有 j 个逆序对」的方案数：
# dp[len][j] = sum(dp[len-1][j-len+1 .. j])，用滚动前缀和实现。
#
# System V AMD64 ABI: edi = n, rsi = requirements, edx = requirementsSize,
#                     rcx = requirementsColSize

    .text
    .globl  numberOfPermutations
    .type   numberOfPermutations, @function
numberOfPermutations:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $32, %rsp
    movl    %edi, %r12d
    movq    %rsi, (%rsp)
    movl    %edx, 8(%rsp)
    leaq    rq(%rip), %rbx
    xorl    %ecx, %ecx
.Lnpq_rqi:
    cmpl    %r12d, %ecx
    jge     .Lnpq_rqid
    movl    $-1, (%rbx,%rcx,4)
    incl    %ecx
    jmp     .Lnpq_rqi
.Lnpq_rqid:
    xorl    %r14d, %r14d            # 最大约束值
    xorl    %ecx, %ecx
.Lnpq_rl:
    cmpl    8(%rsp), %ecx
    jge     .Lnpq_rd
    movq    (%rsp), %rax
    movslq  %ecx, %rdx
    movq    (%rax,%rdx,8), %rax
    movl    (%rax), %edx
    movl    4(%rax), %r8d
    movslq  %edx, %rdx
    movl    %r8d, (%rbx,%rdx,4)
    cmpl    %r14d, %r8d
    jle     .Lnpq_rn
    movl    %r8d, %r14d
.Lnpq_rn:
    incl    %ecx
    jmp     .Lnpq_rl
.Lnpq_rd:
    leaq    pr1(%rip), %rbp
    leaq    pr2(%rip), %r15
    xorl    %ecx, %ecx
.Lnpq_zi:
    cmpl    %r14d, %ecx
    jg      .Lnpq_zid
    movl    $0, (%rbp,%rcx,4)
    incl    %ecx
    jmp     .Lnpq_zi
.Lnpq_zid:
    movl    $1, (%rbp)
    movl    $2, %r8d
.Lnpq_il:
    cmpl    %r12d, %r8d
    jg      .Lnpq_id
    xorl    %ecx, %ecx
.Lnpq_zi2:
    cmpl    %r14d, %ecx
    jg      .Lnpq_zi2d
    movl    $0, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lnpq_zi2
.Lnpq_zi2d:
    xorq    %r9, %r9
    xorl    %ecx, %ecx
.Lnpq_jl:
    cmpl    %r14d, %ecx
    jg      .Lnpq_jd
    movslq  %ecx, %rax
    movslq  (%rbp,%rax,4), %rdx
    addq    %rdx, %r9
    movl    %ecx, %eax
    subl    %r8d, %eax
    testl   %eax, %eax
    js      .Lnpq_jn
    cltq
    movslq  (%rbp,%rax,4), %rdx
    subq    %rdx, %r9
.Lnpq_jn:
    movq    %r9, %rax
    movl    $1000000007, %edi
    cqto
    idivq   %rdi
    movq    %rdx, %r9
    testq   %r9, %r9
    jge     .Lnpq_jok
    addq    %rdi, %r9
.Lnpq_jok:
    movslq  %ecx, %rax
    movl    %r9d, (%r15,%rax,4)
    incl    %ecx
    jmp     .Lnpq_jl
.Lnpq_jd:
    leal    -1(%r8), %eax
    cltq
    movl    (%rbx,%rax,4), %eax
    cmpl    $0, %eax
    jl      .Lnpq_sw
    movl    %eax, %r10d
    xorl    %ecx, %ecx
.Lnpq_kl:
    cmpl    %r14d, %ecx
    jg      .Lnpq_kd
    cmpl    %r10d, %ecx
    je      .Lnpq_kn
    movl    $0, (%r15,%rcx,4)
.Lnpq_kn:
    incl    %ecx
    jmp     .Lnpq_kl
.Lnpq_kd:
.Lnpq_sw:
    movq    %rbp, %rax
    movq    %r15, %rbp
    movq    %rax, %r15
    incl    %r8d
    jmp     .Lnpq_il
.Lnpq_id:
    movl    %r12d, %eax
    decl    %eax
    cltq
    movslq  (%rbx,%rax,4), %rax
    movl    (%rbp,%rax,4), %eax
    addq    $32, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   numberOfPermutations, .-numberOfPermutations

    .bss
    .align  4
rq:
    .zero   1220
pr1:
    .zero   1620
pr2:
    .zero   1620

    .section .note.GNU-stack,"",@progbits