# LeetCode 2285. Maximum Total Importance of Roads
# long long maximumImportance(int n, int **roads, int roadsSize,
#                             int *roadsColSize)
# 一条边 (u, v) 对总重要性的贡献是 imp[u] + imp[v]，
# 所以总贡献等于 sum(degree[i] * imp[i])。
# 为了让乘积最大，应把最大的重要性赋给度数最大的节点。
# 这里先统计度数，再用计数排序从小到大分配 1..n。
#
# System V AMD64 ABI: edi = n, rsi = roads, edx = roadsSize,
#                     rcx = roadsColSize, 返回值 rax

    .text
    .globl  maximumImportance
    .type   maximumImportance, @function
maximumImportance:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r12d             # n
    movq    %rsi, %r13              # roads
    movl    %edx, %r14d             # roadsSize
    leaq    imp_degree(%rip), %rbx
    leaq    imp_freq(%rip), %r15

    xorl    %ecx, %ecx
.Lmi_clear:
    cmpl    %r12d, %ecx
    jge     .Lmi_count_edges
    movl    $0, (%rbx,%rcx,4)
    movl    $0, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lmi_clear

.Lmi_count_edges:
    xorl    %r8d, %r8d
.Lmi_edge_loop:
    cmpl    %r14d, %r8d
    jge     .Lmi_build_freq
    movq    (%r13,%r8,8), %rax
    movl    (%rax), %ecx
    movl    4(%rax), %edx
    incl    (%rbx,%rcx,4)
    incl    (%rbx,%rdx,4)
    incl    %r8d
    jmp     .Lmi_edge_loop

.Lmi_build_freq:
    xorl    %ecx, %ecx
.Lmi_freq_loop:
    cmpl    %r12d, %ecx
    jge     .Lmi_sum_init
    movl    (%rbx,%rcx,4), %eax
    incl    (%r15,%rax,4)
    incl    %ecx
    jmp     .Lmi_freq_loop

.Lmi_sum_init:
    xorl    %r9d, %r9d              # total
    movl    $1, %r10d               # 当前分配的重要性
    xorl    %ecx, %ecx              # 度数 d
.Lmi_sum_loop:
    cmpl    %r12d, %ecx
    jge     .Lmi_done
    movl    (%r15,%rcx,4), %r11d    # 度数为 d 的节点数
.Lmi_next_node:
    testl   %r11d, %r11d
    jz      .Lmi_next_degree
    movslq  %ecx, %rax
    imulq   %r10, %rax
    addq    %rax, %r9
    incl    %r10d
    decl    %r11d
    jmp     .Lmi_next_node

.Lmi_next_degree:
    incl    %ecx
    jmp     .Lmi_sum_loop

.Lmi_done:
    movq    %r9, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumImportance, .-maximumImportance

    .bss
    .align  4
imp_degree:
    .zero   400004
    .align  4
imp_freq:
    .zero   400004

    .section .note.GNU-stack,"",@progbits