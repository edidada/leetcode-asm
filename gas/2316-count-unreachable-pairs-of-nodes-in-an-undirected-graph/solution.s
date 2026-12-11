# LeetCode 2316. Count Unreachable Pairs of Nodes in an Undirected Graph
# long long countPairs(int n, int **edges, int edgesSize, int *edgesColSize)
# 用并查集维护连通分量。统计每个分量的大小后，依次处理各分量：
# 若当前分量大小为 s、剩余未处理节点数为 rest，
# 则它与其余分量组成的不可达点对数为 s * (rest - s)。
#
# System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
#                     rcx = edgesColSize, 返回值 rax

    .text
    .globl  countPairs
    .type   countPairs, @function
countPairs:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d             # n
    movq    %rsi, %r13              # edges
    movl    %edx, %r14d             # edgesSize
    leaq    dsu_parent(%rip), %rbx
    leaq    dsu_size(%rip), %r15

    xorl    %ecx, %ecx
.Lcp_init:
    cmpl    %r12d, %ecx
    jge     .Lcp_init_done
    movl    %ecx, (%rbx,%rcx,4)
    movl    $1, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lcp_init

.Lcp_init_done:
    xorl    %r8d, %r8d              # 边的下标
.Lcp_edge_loop:
    cmpl    %r14d, %r8d
    jge     .Lcp_compute

    movq    (%r13,%r8,8), %rax
    movl    (%rax), %edi            # u
    movl    4(%rax), %esi           # v

    call    .Ldsu_find
    movl    %eax, %r9d              # root(u)
    movl    %esi, %edi
    call    .Ldsu_find
    movl    %eax, %r10d             # root(v)

    cmpl    %r10d, %r9d
    je      .Lcp_edge_next

    movl    (%r15,%r9,4), %eax      # size(root u)
    movl    (%r15,%r10,4), %edx     # size(root v)
    cmpl    %edx, %eax
    jge     .Lcp_u_bigger

    # 把 u 合并到 v
    movl    %r10d, (%rbx,%r9,4)
    addl    %eax, (%r15,%r10,4)
    jmp     .Lcp_edge_next

.Lcp_u_bigger:
    # 把 v 合并到 u
    movl    %r9d, (%rbx,%r10,4)
    addl    %edx, (%r15,%r9,4)

.Lcp_edge_next:
    incl    %r8d
    jmp     .Lcp_edge_loop

.Lcp_compute:
    movq    %r12, %rsi              # 剩余节点数
    xorl    %r9d, %r9d              # 不可达点对数
    xorl    %ecx, %ecx
.Lcp_comp_loop:
    cmpl    %r12d, %ecx
    jge     .Lcp_finish
    cmpl    %ecx, (%rbx,%rcx,4)
    jne     .Lcp_comp_next
    movslq  (%r15,%rcx,4), %rax     # 分量大小
    movq    %rsi, %rdx
    subq    %rax, %rdx
    imulq   %rax, %rdx
    addq    %rdx, %r9
    subq    %rax, %rsi
.Lcp_comp_next:
    incl    %ecx
    jmp     .Lcp_comp_loop

.Lcp_finish:
    movq    %r9, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countPairs, .-countPairs

# dsu_find: edi = 节点, 返回 eax = 根；只破坏 eax, rdx
.Ldsu_find:
    movl    %edi, %eax
    leaq    dsu_parent(%rip), %rdx
.Ldf_loop:
    cmpl    %eax, (%rdx,%rax,4)
    je      .Ldf_done
    movl    (%rdx,%rax,4), %eax
    jmp     .Ldf_loop
.Ldf_done:
    ret

    .bss
    .align  4
dsu_parent:
    .zero   400004
    .align  4
dsu_size:
    .zero   400004

    .section .note.GNU-stack,"",@progbits