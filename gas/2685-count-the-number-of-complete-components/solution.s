# LeetCode 2685. Count the Number of Complete Components
# int countCompleteComponents(int n, int **edges, int edgesSize, int *edgesColSize)
# 并查集合并后统计每个连通分量的顶点数与边数；
# 完全分量满足 edges == v * (v - 1) / 2。
#
# System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize, rcx = edgesColSize

    .text
    .globl  countCompleteComponents
    .type   countCompleteComponents, @function
countCompleteComponents:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d             # n
    movq    %rsi, %r13              # edges
    movl    %edx, %r14d             # edgesSize
    leaq    cc_parent(%rip), %rbx
    leaq    cc_vcnt(%rip), %rbp
    leaq    cc_ecnt(%rip), %r15

    # 初始化
    xorl    %eax, %eax
.Lcc_init:
    cmpl    %r12d, %eax
    jge     .Lcc_union_setup
    movl    %eax, (%rbx,%rax,4)
    incl    %eax
    jmp     .Lcc_init

.Lcc_union_setup:
    xorl    %r8d, %r8d              # 边下标
.Lcc_union:
    cmpl    %r14d, %r8d
    jge     .Lcc_count_edges_setup
    movq    (%r13,%r8,8), %rax
    movl    (%rax), %edi            # u
    movl    4(%rax), %esi           # v

    movl    %edi, %eax
    call    .Lcc_find
    movl    %eax, %r9d              # ru
    movl    %esi, %eax
    call    .Lcc_find
    cmpl    %eax, %r9d
    je      .Lcc_next_union
    movl    %r9d, (%rbx,%rax,4)
.Lcc_next_union:
    incl    %r8d
    jmp     .Lcc_union

.Lcc_count_edges_setup:
    xorl    %eax, %eax
.Lcc_zero_e:
    cmpl    %r12d, %eax
    jge     .Lcc_count_edges
    movl    $0, (%r15,%rax,4)
    incl    %eax
    jmp     .Lcc_zero_e

.Lcc_count_edges:
    xorl    %r8d, %r8d
.Lcc_edge_loop:
    cmpl    %r14d, %r8d
    jge     .Lcc_count_v_setup
    movq    (%r13,%r8,8), %rax
    movl    (%rax), %eax            # u
    call    .Lcc_find
    incl    (%r15,%rax,4)
    incl    %r8d
    jmp     .Lcc_edge_loop

.Lcc_count_v_setup:
    xorl    %eax, %eax
.Lcc_zero_v:
    cmpl    %r12d, %eax
    jge     .Lcc_count_v
    movl    $0, (%rbp,%rax,4)
    incl    %eax
    jmp     .Lcc_zero_v

.Lcc_count_v:
    xorl    %r8d, %r8d
.Lcc_vertex_loop:
    cmpl    %r12d, %r8d
    jge     .Lcc_answer
    movl    %r8d, %eax
    call    .Lcc_find
    incl    (%rbp,%rax,4)
    incl    %r8d
    jmp     .Lcc_vertex_loop

.Lcc_answer:
    xorl    %r9d, %r9d              # 完全分量个数
    xorl    %r8d, %r8d
.Lcc_root_loop:
    cmpl    %r12d, %r8d
    jge     .Lcc_done
    cmpl    %r8d, (%rbx,%r8,4)
    jne     .Lcc_next_root
    movl    (%rbp,%r8,4), %eax      # 顶点数 v
    movl    (%r15,%r8,4), %ecx      # 边数 e
    leal    -1(%rax), %edx
    imull   %eax, %edx              # v * (v - 1)
    shll    $1, %ecx                # 2e
    cmpl    %edx, %ecx
    jne     .Lcc_next_root
    incl    %r9d
.Lcc_next_root:
    incl    %r8d
    jmp     .Lcc_root_loop

.Lcc_done:
    movl    %r9d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   countCompleteComponents, .-countCompleteComponents

# int cc_find(int x)：入参 eax，返回根；路径减半
.Lcc_find:
    movl    (%rbx,%rax,4), %ecx
    cmpl    %eax, %ecx
    je      .Lcf_ret
    movl    (%rbx,%rcx,4), %edx
    movl    %edx, (%rbx,%rax,4)
    movl    %edx, %eax
    jmp     .Lcc_find
.Lcf_ret:
    ret

    .bss
    .align  4
cc_parent:
    .zero   16384
cc_vcnt:
    .zero   16384
cc_ecnt:
    .zero   16384

    .section .note.GNU-stack,"",@progbits