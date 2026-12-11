# LeetCode 2608. Shortest Cycle in a Graph
# int findShortestCycle(int n, int **edges, int edgesSize, int *edgesColSize)
# 对每个起点做 BFS；遇到已访问且不是父结点的邻居时得到环
#   环长 = dist[u] + dist[v] + 1
# 取所有起点中的最小值；无环返回 -1。
#
# System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize, rcx = edgesColSize

    .text
    .globl  findShortestCycle
    .type   findShortestCycle, @function
findShortestCycle:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d             # n
    movq    %rsi, %r13              # edges
    movl    %edx, %r14d             # edgesSize

    # 统计度数
    leaq    sc_deg(%rip), %rbx
    xorl    %eax, %eax
.Lsc_zero_deg:
    cmpl    %r12d, %eax
    jge     .Lsc_degree
    movl    $0, (%rbx,%rax,4)
    incl    %eax
    jmp     .Lsc_zero_deg

.Lsc_degree:
    xorl    %ecx, %ecx
.Lsc_degree_loop:
    cmpl    %r14d, %ecx
    jge     .Lsc_start
    movq    (%r13,%rcx,8), %rax
    movl    (%rax), %edx            # u
    movl    4(%rax), %esi           # v
    incl    (%rbx,%rdx,4)
    incl    (%rbx,%rsi,4)
    incl    %ecx
    jmp     .Lsc_degree_loop

.Lsc_start:
    # 前缀和得到 CSR 起点
    leaq    sc_start(%rip), %rbp
    movl    $0, (%rbp)
    xorl    %eax, %eax
.Lsc_prefix:
    cmpl    %r12d, %eax
    jge     .Lsc_cursor
    movl    (%rbx,%rax,4), %ecx
    addl    (%rbp,%rax,4), %ecx
    movl    %ecx, 4(%rbp,%rax,4)
    incl    %eax
    jmp     .Lsc_prefix

.Lsc_cursor:
    leaq    sc_cur(%rip), %r8
    xorl    %eax, %eax
.Lsc_cursor_loop:
    cmpl    %r12d, %eax
    jge     .Lsc_fill_start
    movl    (%rbp,%rax,4), %ecx
    movl    %ecx, (%r8,%rax,4)
    incl    %eax
    jmp     .Lsc_cursor_loop

.Lsc_fill_start:
    leaq    sc_adj(%rip), %r9
    xorl    %ecx, %ecx
.Lsc_fill:
    cmpl    %r14d, %ecx
    jge     .Lsc_bfs_setup
    movq    (%r13,%rcx,8), %rax
    movl    (%rax), %edx            # u
    movl    4(%rax), %esi           # v
    movl    (%r8,%rdx,4), %edi
    movl    %esi, (%r9,%rdi,4)
    incl    %edi
    movl    %edi, (%r8,%rdx,4)
    movl    (%r8,%rsi,4), %edi
    movl    %edx, (%r9,%rdi,4)
    incl    %edi
    movl    %edi, (%r8,%rsi,4)
    incl    %ecx
    jmp     .Lsc_fill

.Lsc_bfs_setup:
    movq    %rbp, %rdi              # start 数组
    leaq    sc_adj(%rip), %r14      # adj 数组
    movl    $0x7fffffff, %r15d      # 最优环长
    xorl    %r10d, %r10d            # 起点 s

.Lsc_source:
    cmpl    %r12d, %r10d
    jge     .Lsc_finish

    # dist[] = -1
    leaq    sc_dist(%rip), %r8
    xorl    %eax, %eax
.Lsc_init_dist:
    cmpl    %r12d, %eax
    jge     .Lsc_set_source
    movl    $-1, (%r8,%rax,4)
    incl    %eax
    jmp     .Lsc_init_dist

.Lsc_set_source:
    leaq    sc_par(%rip), %r9
    movl    $0, (%r8,%r10,4)
    movl    $-1, (%r9,%r10,4)
    leaq    sc_queue(%rip), %r11
    movl    %r10d, (%r11)
    xorl    %ebx, %ebx              # head
    movl    $1, %ebp                # tail

.Lsc_while:
    cmpl    %ebp, %ebx
    jge     .Lsc_next_source
    movl    (%r11,%rbx,4), %edx     # u
    incl    %ebx
    movl    (%rdi,%rdx,4), %ecx     # p = start[u]
    movl    4(%rdi,%rdx,4), %esi    # end

.Lsc_adj:
    cmpl    %esi, %ecx
    jge     .Lsc_while
    movl    (%r14,%rcx,4), %r13d    # v
    incl    %ecx
    cmpl    $-1, (%r8,%r13,4)
    jne     .Lsc_visited
    movl    (%r8,%rdx,4), %eax
    incl    %eax
    movl    %eax, (%r8,%r13,4)
    movl    %edx, (%r9,%r13,4)
    movl    %r13d, (%r11,%rbp,4)
    incl    %ebp
    jmp     .Lsc_adj
.Lsc_visited:
    cmpl    %r13d, (%r9,%rdx,4)
    je      .Lsc_adj
    movl    (%r8,%rdx,4), %eax
    addl    (%r8,%r13,4), %eax
    incl    %eax
    cmpl    %r15d, %eax
    jge     .Lsc_adj
    movl    %eax, %r15d
    jmp     .Lsc_adj

.Lsc_next_source:
    incl    %r10d
    jmp     .Lsc_source

.Lsc_finish:
    cmpl    $0x7fffffff, %r15d
    je      .Lsc_no_cycle
    movl    %r15d, %eax
    jmp     .Lsc_ret
.Lsc_no_cycle:
    movl    $-1, %eax
.Lsc_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findShortestCycle, .-findShortestCycle

    .bss
    .align  4
sc_deg:
    .zero   16384
sc_start:
    .zero   16388
sc_cur:
    .zero   16384
sc_adj:
    .zero   32768
sc_dist:
    .zero   16384
sc_par:
    .zero   16384
sc_queue:
    .zero   16384

    .section .note.GNU-stack,"",@progbits