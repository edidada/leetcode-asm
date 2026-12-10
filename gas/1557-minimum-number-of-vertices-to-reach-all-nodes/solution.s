# LeetCode 1557. Minimum Number of Vertices to Reach All Nodes
# int *findSmallestSetOfVertices(int n, int **edges, int edgesSize,
#                                int *edgesColSize, int *returnSize)
# 在有向无环图中，入度为 0 的节点必须作为起点；从所有入度为 0 的节点出发
# 可以到达其余所有节点，因此答案就是入度为 0 的节点集合。
#
# System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
#                     rcx = edgesColSize, r8 = returnSize

    .text
    .globl  findSmallestSetOfVertices
    .type   findSmallestSetOfVertices, @function
findSmallestSetOfVertices:
    leaq    reach_indeg(%rip), %r9
    xorl    %ecx, %ecx
.Lrv_zero:
    cmpl    %edi, %ecx
    jge     .Lrv_edges_init
    movl    $0, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lrv_zero

.Lrv_edges_init:
    xorl    %ecx, %ecx
.Lrv_edge_loop:
    cmpl    %edx, %ecx
    jge     .Lrv_collect_init
    movq    (%rsi,%rcx,8), %rax
    movl    4(%rax), %eax           # 边的终点
    incl    (%r9,%rax,4)
    incl    %ecx
    jmp     .Lrv_edge_loop

.Lrv_collect_init:
    leaq    reach_result(%rip), %r10
    xorl    %ecx, %ecx              # 节点
    xorl    %r11d, %r11d            # 结果数量
.Lrv_collect:
    cmpl    %edi, %ecx
    jge     .Lrv_done
    cmpl    $0, (%r9,%rcx,4)
    jne     .Lrv_collect_next
    movl    %ecx, (%r10,%r11,4)
    incl    %r11d
.Lrv_collect_next:
    incl    %ecx
    jmp     .Lrv_collect

.Lrv_done:
    movl    %r11d, (%r8)
    movq    %r10, %rax
    ret
    .size   findSmallestSetOfVertices, .-findSmallestSetOfVertices

    .bss
    .align  4
reach_indeg:
    .zero   400000
reach_result:
    .zero   400000

    .section .note.GNU-stack,"",@progbits