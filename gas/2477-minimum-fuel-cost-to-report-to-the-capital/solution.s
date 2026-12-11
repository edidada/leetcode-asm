# LeetCode 2477. Minimum Fuel Cost to Report to the Capital
# long long minimumFuelCost(int **roads, int roadsSize,
#                          int *roadsColSize, int seats)
# 以 0 号城市为根建树。BFS 求出父节点与遍历顺序，再逆序计算子树大小：
# 对每个非根节点 u，贡献 ceil(size[u] / seats) 升油。
#
# System V AMD64 ABI: rdi = roads, esi = roadsSize, rdx = roadsColSize, ecx = seats

    .text
    .globl  minimumFuelCost
    .type   minimumFuelCost, @function
minimumFuelCost:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %ecx, %r12d             # seats
    movl    %esi, %r14d
    incl    %r14d                   # n = roadsSize + 1
    leaq    mfc_head(%rip), %rbx
    leaq    mfc_to(%rip), %rbp
    leaq    mfc_next(%rip), %r15
    leaq    mfc_parent(%rip), %r10
    leaq    mfc_order(%rip), %r11
    movq    %rdi, %rdx              # roads

    # 邻接表头初始化为 -1
    movq    %rbx, %rdi
    movl    %r14d, %ecx
    movl    $-1, %eax
    cld
    rep stosl

    # 建无向图
    xorl    %r8d, %r8d
.Lmf_build:
    cmpl    %esi, %r8d
    jge     .Lmf_built
    movq    (%rdx,%r8,8), %rax
    movl    (%rax), %edi
    movl    4(%rax), %ecx
    leal    (%r8,%r8), %eax
    movl    %ecx, (%rbp,%rax,4)
    movl    (%rbx,%rdi,4), %r9d
    movl    %r9d, (%r15,%rax,4)
    movl    %eax, (%rbx,%rdi,4)
    incl    %eax
    movl    %edi, (%rbp,%rax,4)
    movl    (%rbx,%rcx,4), %r9d
    movl    %r9d, (%r15,%rax,4)
    movl    %eax, (%rbx,%rcx,4)
    incl    %r8d
    jmp     .Lmf_build

.Lmf_built:
    movl    $-1, (%r10)
    movl    $0, (%r11)
    xorl    %r8d, %r8d              # BFS head
    movl    $1, %r9d                # BFS tail

.Lmf_bfs:
    cmpl    %r9d, %r8d
    jge     .Lmf_bfs_done
    movl    (%r11,%r8,4), %eax
    incl    %r8d
    movl    (%rbx,%rax,4), %ecx
.Lmf_edge:
    cmpl    $-1, %ecx
    je      .Lmf_bfs
    movl    (%rbp,%rcx,4), %edi
    cmpl    (%r10,%rax,4), %edi
    je      .Lmf_edge_next
    movl    %eax, (%r10,%rdi,4)
    movl    %edi, (%r11,%r9,4)
    incl    %r9d
.Lmf_edge_next:
    movl    (%r15,%rcx,4), %ecx
    jmp     .Lmf_edge

.Lmf_bfs_done:
    leaq    mfc_size(%rip), %rdi
    movl    %r14d, %ecx
    movl    $1, %eax
    rep stosl
    leaq    mfc_size(%rip), %rdi
    xorl    %r13d, %r13d            # fuel (long long)
    decl    %r9d                    # 从最后一个节点开始

.Lmf_rev:
    testl   %r9d, %r9d
    jle     .Lmf_done
    movl    (%r11,%r9,4), %r8d
    movl    (%rdi,%r8,4), %ecx
    movl    %ecx, %eax
    addl    %r12d, %eax
    decl    %eax
    xorl    %edx, %edx
    divl    %r12d
    addq    %rax, %r13
    movl    (%r10,%r8,4), %edx
    movl    (%rdi,%rdx,4), %eax
    addl    %ecx, %eax
    movl    %eax, (%rdi,%rdx,4)
    decl    %r9d
    jmp     .Lmf_rev

.Lmf_done:
    movq    %r13, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minimumFuelCost, .-minimumFuelCost

    .bss
    .align  4
mfc_head:
    .zero   400020
mfc_to:
    .zero   800040
mfc_next:
    .zero   800040
mfc_parent:
    .zero   400020
mfc_order:
    .zero   400020
mfc_size:
    .zero   400020

    .section .note.GNU-stack,"",@progbits