# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1192. Critical Connections in a Network
    # int** criticalConnections(int n, int** connections, int connectionsSize,
    #                           int* connectionsColSize, int* returnSize, int** returnColumnSizes)
    #
    # Tarjan 求桥：disc/low + 递归 DFS，跳过父边（按边号跳过，避免重边误判）。
    .bss
    .balign 8
tc_deg:
    .zero 100005 * 4
tc_start:
    .zero 100006 * 4
tc_adj:
    .zero 200010 * 4
tc_eid:
    .zero 200010 * 4
tc_disc:
    .zero 100005 * 4
tc_low:
    .zero 100005 * 4
tc_timer:
    .zero 1 * 4
tc_cnt:
    .zero 1 * 4
tc_buf:
    .zero 200010 * 4
    .text
    # edi = u, esi = 父边编号
tc_dfs:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %ebx
    movl %esi, %ebp
    movl tc_timer(%rip), %eax
    leaq tc_disc(%rip), %rcx
    movl %eax, (%rcx,%rbx,4)
    leaq tc_low(%rip), %rcx
    movl %eax, (%rcx,%rbx,4)
    incl tc_timer(%rip)
    leaq tc_start(%rip), %rcx
    movl (%rcx,%rbx,4), %r12d  # i
    movl 4(%rcx,%rbx,4), %r15d  # end
.Ltc_dfsloop:
    cmpl %r15d, %r12d
    jge .Ltc_dfsdone
    leaq tc_eid(%rip), %rcx
    movslq %r12d, %rax
    movl (%rcx,%rax,4), %r13d  # 边号
    cmpl %ebp, %r13d
    je .Ltc_dfsnext
    leaq tc_adj(%rip), %rcx
    movl (%rcx,%rax,4), %r14d  # v
    leaq tc_disc(%rip), %rcx
    cmpl $-1, (%rcx,%r14,4)
    jne .Ltc_dfsback
    movl %r14d, %edi
    movl %r13d, %esi
    call tc_dfs
    # low[u] = min(low[u], low[v])
    leaq tc_low(%rip), %rcx
    movl (%rcx,%r14,4), %eax
    movl (%rcx,%rbx,4), %edx
    cmpl %edx, %eax
    jge .Ltc_dfschk
    movl %eax, (%rcx,%rbx,4)
.Ltc_dfschk:
    # low[v] > disc[u] 则是桥
    leaq tc_disc(%rip), %rcx
    movl (%rcx,%rbx,4), %edx
    leaq tc_low(%rip), %rcx
    movl (%rcx,%r14,4), %eax
    cmpl %edx, %eax
    jle .Ltc_dfsnext
    leaq tc_buf(%rip), %rcx
    movslq tc_cnt(%rip), %rdx
    movl %ebx, (%rcx,%rdx,8)
    movl %r14d, 4(%rcx,%rdx,8)
    incl tc_cnt(%rip)
    jmp .Ltc_dfsnext
.Ltc_dfsback:
    # 已访问：low[u] = min(low[u], disc[v])
    leaq tc_disc(%rip), %rcx
    movl (%rcx,%r14,4), %eax
    leaq tc_low(%rip), %rcx
    movl (%rcx,%rbx,4), %edx
    cmpl %edx, %eax
    jge .Ltc_dfsnext
    movl %eax, (%rcx,%rbx,4)
.Ltc_dfsnext:
    incl %r12d
    jmp .Ltc_dfsloop
.Ltc_dfsdone:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .globl criticalConnections
criticalConnections:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movl %edi, %r12d  # n
    movq %rsi, %rbx  # connections
    movl %edx, %r13d  # m
    movq %rcx, (%rsp)  # colSize
    movq %r8, 8(%rsp)  # returnSize
    movq %r9, 16(%rsp)  # returnColumnSizes
    # 度数
    leaq tc_deg(%rip), %r14
    movl %r12d, %ecx
    xorl %eax, %eax
    movq %r14, %rdi
    rep stosl
    xorl %ecx, %ecx
.LcriticalConnectionsd1:
    cmpl %r13d, %ecx
    jge .LcriticalConnectionsd1d
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rax
    movl (%rax), %edx
    movl 4(%rax), %esi
    incl (%r14,%rdx,4)
    incl (%r14,%rsi,4)
    incl %ecx
    jmp .LcriticalConnectionsd1
.LcriticalConnectionsd1d:
    # 前缀和 -> start
    leaq tc_start(%rip), %r15
    xorl %ecx, %ecx
    xorl %eax, %eax
.LcriticalConnectionsp1:
    cmpl %r12d, %ecx
    jge .LcriticalConnectionsp1d
    movl %eax, (%r15,%rcx,4)
    addl (%r14,%rcx,4), %eax
    incl %ecx
    jmp .LcriticalConnectionsp1
.LcriticalConnectionsp1d:
    movl %eax, (%r15,%rcx,4)
    # 填充邻接表（就地用 deg 当游标）
    leaq tc_deg(%rip), %r14
    movl %r12d, %ecx
    xorl %eax, %eax
    movq %r14, %rdi
    rep stosl
    leaq tc_adj(%rip), %rbp
    leaq tc_eid(%rip), %r11
    xorl %ecx, %ecx
.LcriticalConnectionsf1:
    cmpl %r13d, %ecx
    jge .LcriticalConnectionsf1d
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rax
    movl (%rax), %edx
    movl 4(%rax), %esi
    movl (%r15,%rdx,4), %edi
    addl (%r14,%rdx,4), %edi
    incl (%r14,%rdx,4)
    movslq %edi, %rdi
    movl %esi, (%rbp,%rdi,4)
    movl %ecx, (%r11,%rdi,4)
    movl (%r15,%rsi,4), %edi
    addl (%r14,%rsi,4), %edi
    incl (%r14,%rsi,4)
    movslq %edi, %rdi
    movl %edx, (%rbp,%rdi,4)
    movl %ecx, (%r11,%rdi,4)
    incl %ecx
    jmp .LcriticalConnectionsf1
.LcriticalConnectionsf1d:
    # disc/low = -1
    leaq tc_disc(%rip), %rdi
    movl %r12d, %ecx
    movl $-1, %eax
    rep stosl
    leaq tc_low(%rip), %rdi
    movl %r12d, %ecx
    movl $-1, %eax
    rep stosl
    movl $0, tc_timer(%rip)
    movl $0, tc_cnt(%rip)
    xorl %ebp, %ebp
.LcriticalConnectionsdfs1:
    cmpl %r12d, %ebp
    jge .LcriticalConnectionsdfs1d
    leaq tc_disc(%rip), %rcx
    cmpl $-1, (%rcx,%rbp,4)
    jne .LcriticalConnectionsdfs1n
    movl %ebp, %edi
    movl $-1, %esi
    call tc_dfs
.LcriticalConnectionsdfs1n:
    incl %ebp
    jmp .LcriticalConnectionsdfs1
.LcriticalConnectionsdfs1d:
    # 组装返回
    movl tc_cnt(%rip), %ebp
    movl %ebp, %edi
    shll $3, %edi
    call malloc@PLT
    movq %rax, %r14
    movl %ebp, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, %r15
    xorl %ecx, %ecx
.LcriticalConnectionso1:
    cmpl %ebp, %ecx
    jge .LcriticalConnectionso1d
    movl %ecx, %eax
    shll $2, %eax
    leaq tc_buf(%rip), %rdi
    movslq %eax, %rax
    leaq (%rdi,%rax,2), %rdi
    movslq %ecx, %rax
    movq %rdi, (%r14,%rax,8)
    movl $2, (%r15,%rax,4)
    incl %ecx
    jmp .LcriticalConnectionso1
.LcriticalConnectionso1d:
    movq 8(%rsp), %rcx
    movl %ebp, (%rcx)
    movq 16(%rsp), %rcx
    movq %r15, (%rcx)
    movq %r14, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

