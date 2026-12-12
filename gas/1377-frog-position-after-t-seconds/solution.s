# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1377. Frog Position After T Seconds
    # double frogPosition(int n, int** edges, int edgesSize, int* edgesColSize,
    #                     int t, int target)
    #
    # 在树上从 1 号点 DFS，每层概率均分给子节点；
    # 到达 target 时若正好用了 t 秒或已无处可跳，则返回当前概率，否则为 0。
    .bss
    .balign 8
h77:
    .zero 105 * 4
to77:
    .zero 210 * 4
nx77:
    .zero 210 * 4
dg77:
    .zero 105 * 4
gn77:
    .zero 1 * 4
gt77:
    .zero 1 * 4
gg77:
    .zero 1 * 4
    .text
    # double frog_dfs(int node, int parent, int depth, double prob)
frog_dfs:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $64, %rsp
    movl %edi, 32(%rsp)
    movl %esi, 36(%rsp)
    movl %edx, 40(%rsp)
    movsd %xmm0, 48(%rsp)
    cmpl gg77(%rip), %edi
    jne .Lfrog_dfsnt
    # 到达 target
    leaq dg77(%rip), %rsi
    movslq %edi, %rax
    movl (%rsi,%rax,4), %ecx
    cmpl $0, 36(%rsp)
    je .Lfrog_dfsnc
    decl %ecx
.Lfrog_dfsnc:
    testl %ecx, %ecx
    jz .Lfrog_dfsretp
    movl 40(%rsp), %eax
    cmpl gt77(%rip), %eax
    jge .Lfrog_dfsretp
    jmp .Lfrog_dfszero
.Lfrog_dfsnt:
    movl 40(%rsp), %eax
    cmpl gt77(%rip), %eax
    jge .Lfrog_dfszero
    leaq dg77(%rip), %rsi
    movslq %edi, %rax
    movl (%rsi,%rax,4), %ecx
    cmpl $0, 36(%rsp)
    je .Lfrog_dfsnc2
    decl %ecx
.Lfrog_dfsnc2:
    testl %ecx, %ecx
    jz .Lfrog_dfszero
    # p = prob / children
    cvtsi2sdl %ecx, %xmm1
    movsd 48(%rsp), %xmm0
    divsd %xmm1, %xmm0
    movsd %xmm0, 56(%rsp)
    pxor %xmm1, %xmm1
    movsd %xmm1, 24(%rsp)
    leaq h77(%rip), %rsi
    movslq %edi, %rax
    movl (%rsi,%rax,4), %ebx
.Lfrog_dfslp:
    cmpl $-1, %ebx
    je .Lfrog_dfslpd
    movslq %ebx, %r12
    leaq to77(%rip), %rdi
    movl (%rdi,%r12,4), %edi
    cmpl 36(%rsp), %edi
    je .Lfrog_dfslpn
    movl 32(%rsp), %esi
    movl 40(%rsp), %edx
    incl %edx
    movsd 56(%rsp), %xmm0
    call frog_dfs
    movsd 24(%rsp), %xmm1
    addsd %xmm0, %xmm1
    movsd %xmm1, 24(%rsp)
.Lfrog_dfslpn:
    leaq nx77(%rip), %rsi
    movl (%rsi,%r12,4), %ebx
    jmp .Lfrog_dfslp
.Lfrog_dfslpd:
    movsd 24(%rsp), %xmm0
    jmp .Lfrog_dfsret
.Lfrog_dfsretp:
    movsd 48(%rsp), %xmm0
    jmp .Lfrog_dfsret
.Lfrog_dfszero:
    pxor %xmm0, %xmm0
.Lfrog_dfsret:
    addq $64, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .globl frogPosition
frogPosition:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movl %edi, gn77(%rip)
    movl %r8d, gt77(%rip)
    movl %r9d, gg77(%rip)
    movq %rsi, %rbx
    movl %edx, %r12d
    leaq h77(%rip), %rdi
    movl $105, %ecx
    movl $-1, %eax
    rep stosl
    leaq dg77(%rip), %rdi
    movl $105, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %r13d, %r13d
    xorl %r14d, %r14d
.LfrogPositioneb:
    cmpl %r12d, %r13d
    jge .LfrogPositionebd
    movq (%rbx,%r13,8), %rax
    movl (%rax), %ecx
    movl 4(%rax), %edx
    # u -> v
    leaq dg77(%rip), %rsi
    movslq %ecx, %r8
    incl (%rsi,%r8,4)
    movslq %edx, %r9
    incl (%rsi,%r9,4)
    leaq h77(%rip), %rdi
    leaq to77(%rip), %r10
    leaq nx77(%rip), %r11
    movl (%rdi,%r8,4), %eax
    movl %r9d, (%r10,%r14,4)
    movl %eax, (%r11,%r14,4)
    movl %r14d, (%rdi,%r8,4)
    incl %r14d
    movl (%rdi,%r9,4), %eax
    movl %r8d, (%r10,%r14,4)
    movl %eax, (%r11,%r14,4)
    movl %r14d, (%rdi,%r9,4)
    incl %r14d
    incl %r13d
    jmp .LfrogPositioneb
.LfrogPositionebd:
    movq $4607182418800017408, %rax
    movq %rax, %xmm0
    movl $1, %edi
    xorl %esi, %esi
    xorl %edx, %edx
    call frog_dfs
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

