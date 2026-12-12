# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3372. Maximize the Number of Target Nodes After Connecting Trees I
    # int *maxTargetNodes(int **edges1, int edges1Size, int *edges1ColSize,
    #                     int **edges2, int edges2Size, int *edges2ColSize,
    #                     int k, int *returnSize)
    # 连接两棵树后，树 1 中结点 i 的目标数为：
    #   树 1 中距 i 不超过 k 的结点数
    # + 树 2 中距某个连接点不超过 k-1 的结点数的最大值
    # 分别用 BFS 统计距离即可。
    #
    # System V AMD64 ABI: 前 6 个参数在寄存器，k 与 returnSize 在栈上
    .bss
    .balign 4
nt_head1:
    .zero 1005 * 4
nt_to1:
    .zero 2005 * 4
nt_nxt1:
    .zero 2005 * 4
nt_head2:
    .zero 1005 * 4
nt_to2:
    .zero 2005 * 4
nt_nxt2:
    .zero 2005 * 4
nt_dist:
    .zero 1005 * 4
nt_queue:
    .zero 1005 * 4
nt_res:
    .zero 1005 * 4
    .text
    .globl maxTargetNodes
maxTargetNodes:
    movl 8(%rsp), %eax  # k
    movq 16(%rsp), %r11  # returnSize
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12  # edges1
    movl %esi, %r13d
    incl %r13d  # n1
    movq %rcx, %r14  # edges2
    movl %r8d, %r15d
    incl %r15d  # n2
    movq %r11, %rbp  # returnSize
    movl %eax, (%rsp)  # k
    movl %r13d, (%rbp)  # *returnSize = n1
    # 建树 2 的邻接表
    movq %r14, %rdi
    movl %r15d, %esi
    decl %esi
    leaq nt_head2(%rip), %rdx
    leaq nt_to2(%rip), %rcx
    leaq nt_nxt2(%rip), %r8
    call build_adj
    # 树 2 中距离不超过 k-1 的结点数最大值
    xorl %ebx, %ebx
    movl (%rsp), %eax
    decl %eax
    js .LmaxTargetNodesmax_done
    movl %eax, 4(%rsp)  # limit = k - 1
    movl $0, 8(%rsp)  # start
.LmaxTargetNodesmax_loop:
    movl 8(%rsp), %eax
    cmpl %r15d, %eax
    jge .LmaxTargetNodesmax_done
    leaq nt_head2(%rip), %rdi
    leaq nt_to2(%rip), %rsi
    leaq nt_nxt2(%rip), %rdx
    movl %eax, %ecx
    movl 4(%rsp), %r8d
    movl %r15d, %r9d
    call count_nodes
    cmpl %ebx, %eax
    cmovgl %eax, %ebx
    incl 8(%rsp)
    jmp .LmaxTargetNodesmax_loop
.LmaxTargetNodesmax_done:
    # 建树 1 的邻接表
    movq %r12, %rdi
    movl %r13d, %esi
    decl %esi
    leaq nt_head1(%rip), %rdx
    leaq nt_to1(%rip), %rcx
    leaq nt_nxt1(%rip), %r8
    call build_adj
    movl $0, 8(%rsp)
.LmaxTargetNodesans_loop:
    movl 8(%rsp), %eax
    cmpl %r13d, %eax
    jge .LmaxTargetNodesans_done
    leaq nt_head1(%rip), %rdi
    leaq nt_to1(%rip), %rsi
    leaq nt_nxt1(%rip), %rdx
    movl %eax, %ecx
    movl (%rsp), %r8d
    movl %r13d, %r9d
    call count_nodes
    addl %ebx, %eax
    leaq nt_res(%rip), %rdx
    movl 8(%rsp), %ecx
    movl %eax, (%rdx,%rcx,4)
    incl 8(%rsp)
    jmp .LmaxTargetNodesans_loop
.LmaxTargetNodesans_done:
    leaq nt_res(%rip), %rax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # void build_adj(int **edges, int edgesCount, int *head, int *to, int *nxt)
build_adj:
    pushq %rbx
    movq %rdx, %r9  # head
    movq %rcx, %r10  # to
    movq %r8, %r11  # nxt
    xorl %ecx, %ecx
.Lbuild_adjclear:
    movl $-1, (%r9,%rcx,4)
    incl %ecx
    cmpl %esi, %ecx
    jle .Lbuild_adjclear
    xorl %ecx, %ecx
.Lbuild_adjbuild:
    cmpl %esi, %ecx
    jge .Lbuild_adjdone
    movq (%rdi,%rcx,8), %rax
    movl (%rax), %edx  # u
    movl 4(%rax), %r8d  # v
    leal (%rcx,%rcx,1), %eax
    movl %r8d, (%r10,%rax,4)
    movl (%r9,%rdx,4), %ebx
    movl %ebx, (%r11,%rax,4)
    movl %eax, (%r9,%rdx,4)
    incl %eax
    movl %edx, (%r10,%rax,4)
    movl (%r9,%r8,4), %ebx
    movl %ebx, (%r11,%rax,4)
    movl %eax, (%r9,%r8,4)
    incl %ecx
    jmp .Lbuild_adjbuild
.Lbuild_adjdone:
    popq %rbx
    ret
    # int count_nodes(int *head, int *to, int *nxt, int start, int limit, int n)
count_nodes:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # head
    movq %rsi, %r13  # to
    movq %rdx, %r14  # nxt
    movl %r9d, %ebx  # n
    movl %r8d, %r15d  # limit
    cmpl $0, %r15d
    jl .Lcount_nodeszero
    movl %ecx, %r10d  # start
    leaq nt_dist(%rip), %rbp
    movq %rbp, %rdi
    movl $-1, %eax
    movl %ebx, %ecx
    rep stosl
    leaq nt_queue(%rip), %rdi
    movl %r10d, (%rdi)
    movl $0, (%rbp,%r10,4)
    xorl %r8d, %r8d  # head index
    movl $1, %r9d  # tail
    xorl %r10d, %r10d  # count
.Lcount_nodesloop:
    cmpl %r9d, %r8d
    jge .Lcount_nodesdone
    movl (%rdi,%r8,4), %eax
    incl %r8d
    movl (%rbp,%rax,4), %edx
    incl %r10d
    cmpl %r15d, %edx
    jge .Lcount_nodesnext
    movl (%r12,%rax,4), %ecx
.Lcount_nodesedge:
    cmpl $-1, %ecx
    je .Lcount_nodesnext
    movl (%r13,%rcx,4), %esi
    cmpl $-1, (%rbp,%rsi,4)
    jne .Lcount_nodesedge_next
    leal 1(%rdx), %r11d
    movl %r11d, (%rbp,%rsi,4)
    movl %esi, (%rdi,%r9,4)
    incl %r9d
.Lcount_nodesedge_next:
    movl (%r14,%rcx,4), %ecx
    jmp .Lcount_nodesedge
.Lcount_nodesnext:
    jmp .Lcount_nodesloop
.Lcount_nodesdone:
    movl %r10d, %eax
    jmp .Lcount_nodesret
.Lcount_nodeszero:
    xorl %eax, %eax
.Lcount_nodesret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

