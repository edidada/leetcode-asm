# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1514. Path with Maximum Probability
    # double maxProbability(int n, int** edges, int edgesSize, int* edgesColSize,
    #                       double* succProb, int succProbSize, int start_node, int end_node)
    #
    # 建无向图后用 SPFA 做"最大乘积"松弛。
    .bss
head1514:
    .zero 10005 * 4
to1514:
    .zero 40005 * 4
nxt1514:
    .zero 40005 * 4
prob1514:
    .zero 40005 * 8
dist1514:
    .zero 10005 * 8
inq1514:
    .zero 10005 * 1
q1514:
    .zero 40005 * 4
    .text
    .globl maxProbability
maxProbability:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $64, %rsp
    movl %edi, (%rsp)  # n
    movq %rsi, 8(%rsp)  # edges
    movl %edx, 16(%rsp)  # edgesSize
    movq %r8, 24(%rsp)  # succProb
    movl 16(%rbp), %eax  # start
    movl %eax, 32(%rsp)
    movl 24(%rbp), %eax  # end
    movl %eax, 36(%rsp)
    leaq head1514(%rip), %rbx
    leaq to1514(%rip), %r12
    leaq nxt1514(%rip), %r13
    leaq prob1514(%rip), %r14
    leaq dist1514(%rip), %r15
    xorl %ecx, %ecx
.LmaxProbabilityih:
    cmpl (%rsp), %ecx
    jge .LmaxProbabilityihd
    movslq %ecx, %rax
    movl $-1, (%rbx,%rax,4)
    incl %ecx
    jmp .LmaxProbabilityih
.LmaxProbabilityihd:
    xorl %ecx, %ecx
.LmaxProbabilityeb:
    cmpl 16(%rsp), %ecx
    jge .LmaxProbabilityebd
    movq 8(%rsp), %rsi
    movslq %ecx, %rax
    movq (%rsi,%rax,8), %rsi
    movl (%rsi), %eax  # u
    movl 4(%rsi), %edx  # v
    movq 24(%rsp), %r8
    movslq %ecx, %r9
    movsd (%r8,%r9,8), %xmm0  # p
    movl %ecx, %r10d
    addl %r10d, %r10d  # 2i
    # u -> v
    movslq %r10d, %r9
    movl %edx, (%r12,%r9,4)
    movsd %xmm0, (%r14,%r9,8)
    movslq %eax, %rax
    movl (%rbx,%rax,4), %r11d
    movl %r11d, (%r13,%r9,4)
    movl %r10d, (%rbx,%rax,4)
    # v -> u
    incl %r10d
    movslq %r10d, %r9
    movl (%rsi), %eax
    movl %eax, (%r12,%r9,4)
    movsd %xmm0, (%r14,%r9,8)
    movslq %edx, %rdx
    movl (%rbx,%rdx,4), %r11d
    movl %r11d, (%r13,%r9,4)
    movl %r10d, (%rbx,%rdx,4)
    incl %ecx
    jmp .LmaxProbabilityeb
.LmaxProbabilityebd:
    # 初始化
    leaq inq1514(%rip), %rdi
    xorl %eax, %eax
    movl (%rsp), %ecx
    incl %ecx
.LmaxProbabilityzi:
    testl %ecx, %ecx
    jz .LmaxProbabilityzid
    decl %ecx
    movslq %ecx, %rdx
    movb $0, (%rdi,%rdx,1)
    movq $0, (%r15,%rdx,8)
    jmp .LmaxProbabilityzi
.LmaxProbabilityzid:
    movl 32(%rsp), %eax
    movslq %eax, %rax
    movq $4607182418800017408, %rdx
    movq %rdx, (%r15,%rax,8)
    movb $1, (%rdi,%rax,1)
    leaq q1514(%rip), %r10
    movl %eax, (%r10)
    movl $1, 40(%rsp)  # tail
    movl $0, 44(%rsp)  # head
.LmaxProbabilitysp:
    movl 44(%rsp), %eax
    cmpl 40(%rsp), %eax
    jge .LmaxProbabilityspd
    leaq q1514(%rip), %r10
    movslq %eax, %rax
    movl (%r10,%rax,4), %r8d  # u
    incl 44(%rsp)
    movslq %r8d, %rax
    movb $0, (%rdi,%rax,1)
    movl (%rbx,%rax,4), %r9d  # e
.LmaxProbabilityel:
    cmpl $-1, %r9d
    je .LmaxProbabilitysp
    movslq %r9d, %rax
    movl (%r12,%rax,4), %r11d  # v
    movslq %r8d, %rdx
    movsd (%r15,%rdx,8), %xmm0  # dist[u]
    mulsd (%r14,%rax,8), %xmm0  # dist[u] * p
    movslq %r11d, %rdx
    movsd (%r15,%rdx,8), %xmm1  # dist[v]
    ucomisd %xmm1, %xmm0
    jbe .LmaxProbabilityen
    movsd %xmm0, (%r15,%rdx,8)
    cmpb $0, (%rdi,%rdx,1)
    jne .LmaxProbabilityen
    movb $1, (%rdi,%rdx,1)
    movl 40(%rsp), %eax
    leaq q1514(%rip), %r10
    movslq %eax, %rcx
    movl %r11d, (%r10,%rcx,4)
    incl 40(%rsp)
.LmaxProbabilityen:
    movslq %r9d, %rax
    movl (%r13,%rax,4), %r9d
    jmp .LmaxProbabilityel
.LmaxProbabilityspd:
    movl 36(%rsp), %eax
    movslq %eax, %rax
    movsd (%r15,%rax,8), %xmm0
    addq $64, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

