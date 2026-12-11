# LeetCode 2368. Reachable Nodes With Restrictions
# int reachableNodes(int n, int **edges, int edgesSize,
#                    int *edgesColSize, int *restricted, int restrictedSize)
# 先由边表建立邻接表（链式前向星），把受限节点标记为已访问，
# 再从节点 0 做迭代 DFS，统计能到达的节点数。
#
# System V AMD64 ABI: rdi = n, rsi = edges, edx = edgesSize,
#                     rcx = edgesColSize, r8 = restricted, r9d = restrictedSize

    .text
    .globl  reachableNodes
    .type   reachableNodes, @function
reachableNodes:
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    leaq    rn_head(%rip), %r10
    movl    %edi, %r11d             # n
    xorl    %ecx, %ecx
.Lrn_init:
    cmpl    %r11d, %ecx
    jge     .Lrn_init_done
    movl    $-1, (%r10,%rcx,4)
    incl    %ecx
    jmp     .Lrn_init
.Lrn_init_done:
    leaq    rn_mark(%rip), %r15
    xorl    %ecx, %ecx
.Lrn_clear_mark:
    cmpl    %r11d, %ecx
    jge     .Lrn_clear_done
    movb    $0, (%r15,%rcx)
    incl    %ecx
    jmp     .Lrn_clear_mark
.Lrn_clear_done:
    xorl    %ecx, %ecx
.Lrn_mark:
    cmpl    %r9d, %ecx
    jge     .Lrn_mark_done
    movl    (%r8,%rcx,4), %eax
    movb    $1, (%r15,%rax)
    incl    %ecx
    jmp     .Lrn_mark
.Lrn_mark_done:
    leaq    rn_next(%rip), %r12
    leaq    rn_to(%rip), %r13
    xorl    %r14d, %r14d            # adjacency slot counter
    xorl    %ecx, %ecx              # edge index
.Lrn_edges:
    cmpl    %edx, %ecx
    jge     .Lrn_edges_done
    movq    (%rsi,%rcx,8), %rax
    movl    (%rax), %r8d            # u
    movl    4(%rax), %r9d           # v
    movl    %r9d, (%r13,%r14,4)
    movl    (%r10,%r8,4), %eax
    movl    %eax, (%r12,%r14,4)
    movl    %r14d, (%r10,%r8,4)
    incl    %r14d
    movl    %r8d, (%r13,%r14,4)
    movl    (%r10,%r9,4), %eax
    movl    %eax, (%r12,%r14,4)
    movl    %r14d, (%r10,%r9,4)
    incl    %r14d
    incl    %ecx
    jmp     .Lrn_edges
.Lrn_edges_done:
    leaq    rn_stack(%rip), %r14    # DFS stack
    movl    $0, (%r14)
    movl    $1, %ecx                # stack pointer
    movb    $2, (%r15)              # node 0 visited
    xorl    %r8d, %r8d              # reachable count
.Lrn_dfs:
    testl   %ecx, %ecx
    jz      .Lrn_done
    decl    %ecx
    movl    (%r14,%rcx,4), %eax     # current node
    incl    %r8d
    movl    (%r10,%rax,4), %r9d     # adjacency index
.Lrn_neigh:
    cmpl    $0, %r9d
    jl      .Lrn_dfs
    movl    (%r12,%r9,4), %r11d     # next edge
    movl    (%r13,%r9,4), %edx      # neighbor
    cmpb    $0, (%r15,%rdx)
    jne     .Lrn_skip
    movb    $2, (%r15,%rdx)
    movl    %edx, (%r14,%rcx,4)
    incl    %ecx
.Lrn_skip:
    movl    %r11d, %r9d
    jmp     .Lrn_neigh
.Lrn_done:
    movl    %r8d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    ret
    .size   reachableNodes, .-reachableNodes

    .bss
    .align  4
rn_head:
    .zero   400000
rn_next:
    .zero   800000
rn_to:
    .zero   800000
rn_mark:
    .zero   100000                  # 0 = 未访问, 1 = 受限, 2 = 已访问
rn_stack:
    .zero   400000

    .section .note.GNU-stack,"",@progbits