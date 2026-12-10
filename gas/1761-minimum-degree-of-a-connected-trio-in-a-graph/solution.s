# LeetCode 1761. Minimum Degree of a Connected Trio in a Graph
# int minTrioDegree(int n, int **edges, int edgesSize, int *edgesColSize)
# 用邻接矩阵记录无向边并统计每个点的度数。枚举 i 小于 j 小于 k，
# 若三者两两相连，则删除三条内部边后的度数和为 deg[i]+deg[j]+deg[k]-6。
#
# System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
#                     rcx = edgesColSize, 返回值 eax

    .text
    .globl  minTrioDegree
    .type   minTrioDegree, @function
minTrioDegree:
    pushq   %rbx
    leaq    trio_adj(%rip), %r8
    leaq    trio_deg(%rip), %r9

    # 清空邻接矩阵
    movl    %edi, %eax
    imull   %edi, %eax              # n * n
    xorl    %ecx, %ecx
.Ltd_zero_adj:
    cmpl    %eax, %ecx
    jge     .Ltd_zero_deg_init
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Ltd_zero_adj

.Ltd_zero_deg_init:
    xorl    %ecx, %ecx
.Ltd_zero_deg:
    cmpl    %edi, %ecx
    jge     .Ltd_build_init
    movl    $0, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Ltd_zero_deg

.Ltd_build_init:
    xorl    %ecx, %ecx
.Ltd_edge_loop:
    cmpl    %edx, %ecx
    jge     .Ltd_trio_init
    movq    (%rsi,%rcx,8), %rax
    movl    (%rax), %r10d           # u
    movl    4(%rax), %r11d          # v
    decl    %r10d
    decl    %r11d

    movl    %r10d, %eax
    imull   %edi, %eax
    addl    %r11d, %eax
    movb    $1, (%r8,%rax)

    movl    %r11d, %eax
    imull   %edi, %eax
    addl    %r10d, %eax
    movb    $1, (%r8,%rax)

    incl    (%r9,%r10,4)
    incl    (%r9,%r11,4)
    incl    %ecx
    jmp     .Ltd_edge_loop

.Ltd_trio_init:
    xorl    %r10d, %r10d            # i
    movl    $0x7fffffff, %r11d      # best

.Ltd_trio_i:
    cmpl    %edi, %r10d
    jge     .Ltd_trio_done
    movl    %r10d, %eax
    incl    %eax                    # j = i + 1

.Ltd_trio_j:
    cmpl    %edi, %eax
    jge     .Ltd_next_i

    # adj[i][j] ?
    movl    %r10d, %ecx
    imull   %edi, %ecx
    addl    %eax, %ecx
    cmpb    $0, (%r8,%rcx)
    je      .Ltd_next_j

    leal    1(%rax), %ebx           # k = j + 1

.Ltd_trio_k:
    cmpl    %edi, %ebx
    jge     .Ltd_next_j

    # adj[i][k] ?
    movl    %r10d, %ecx
    imull   %edi, %ecx
    addl    %ebx, %ecx
    cmpb    $0, (%r8,%rcx)
    je      .Ltd_next_k

    # adj[j][k] ?
    movl    %eax, %ecx
    imull   %edi, %ecx
    addl    %ebx, %ecx
    cmpb    $0, (%r8,%rcx)
    je      .Ltd_next_k

    movl    (%r9,%r10,4), %ecx
    addl    (%r9,%rax,4), %ecx
    addl    (%r9,%rbx,4), %ecx
    subl    $6, %ecx
    cmpl    %r11d, %ecx
    jge     .Ltd_next_k
    movl    %ecx, %r11d

.Ltd_next_k:
    incl    %ebx
    jmp     .Ltd_trio_k

.Ltd_next_j:
    incl    %eax
    jmp     .Ltd_trio_j

.Ltd_next_i:
    incl    %r10d
    jmp     .Ltd_trio_i

.Ltd_trio_done:
    cmpl    $0x7fffffff, %r11d
    jne     .Ltd_ret
    movl    $-1, %r11d
.Ltd_ret:
    movl    %r11d, %eax
    popq    %rbx
    ret
    .size   minTrioDegree, .-minTrioDegree

    .bss
    .align  4
trio_adj:
    .zero   160000
    .align  4
trio_deg:
    .zero   1600

    .section .note.GNU-stack,"",@progbits