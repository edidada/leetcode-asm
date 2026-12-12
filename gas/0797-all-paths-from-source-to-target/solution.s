# LeetCode 797. All Paths From Source to Target
# int **allPathsSourceTarget(int **graph, int graphSize, int *graphColSize,
#                            int *returnSize, int **returnColumnSizes)
#
# 递归 DFS：path 保存当前路径，到达 n-1 就复制一份。
#
# System V AMD64 ABI: rdi = graph, esi = graphSize, rdx = graphColSize,
#                     rcx = returnSize, r8 = returnColumnSizes

    .text
    .globl  allPathsSourceTarget
    .type   allPathsSourceTarget, @function
allPathsSourceTarget:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, g_graph(%rip)
    movq    %rdx, g_cs(%rip)
    movl    %esi, g_n(%rip)
    movq    %rcx, %r14
    movq    %r8, %r15

    movl    $4096, %edi
    shlq    $3, %rdi
    call    malloc@PLT
    movq    %rax, g_res(%rip)

    movl    $4096, %edi
    shlq    $2, %rdi
    call    malloc@PLT
    movq    %rax, g_resc(%rip)

    movl    $0, path(%rip)
    movl    $0, g_bn(%rip)

    xorl    %edi, %edi
    movl    $1, %esi
    call    .Lap_dfs

    movl    g_bn(%rip), %eax
    movl    %eax, (%r14)
    movq    g_resc(%rip), %rdi
    movq    %rdi, (%r15)
    movq    g_res(%rip), %rax

    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   allPathsSourceTarget, .-allPathsSourceTarget

# dfs(node = edi, len = esi)
.Lap_dfs:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movl    %edi, %r12d
    movl    %esi, %r13d
    movl    g_n(%rip), %eax
    decl    %eax
    cmpl    %eax, %r12d
    jne     .Lap_expand

    # 到终点：保存路径
    movl    g_bn(%rip), %eax
    movslq  %eax, %rcx
    movq    g_resc(%rip), %rdi
    movl    %r13d, (%rdi,%rcx,4)
    movslq  %r13d, %rdi
    shlq    $2, %rdi
    call    malloc@PLT
    movq    %rax, %rdx
    movl    g_bn(%rip), %ecx
    movslq  %ecx, %rcx
    movq    g_res(%rip), %rsi
    movq    %rdx, (%rsi,%rcx,8)
    movq    %rdx, %r8
    leaq    path(%rip), %rsi
    movq    %r8, %rdi
    movslq  %r13d, %rdx
    shlq    $2, %rdx
    call    memcpy@PLT
    incl    g_bn(%rip)
    jmp     .Lap_done

.Lap_expand:
    movq    g_graph(%rip), %rax
    movslq  %r12d, %rcx
    movq    (%rax,%rcx,8), %rbx
    movq    g_cs(%rip), %rax
    movslq  %r12d, %rcx
    movl    (%rax,%rcx,4), %r15d
    xorl    %r14d, %r14d
.Lap_nl:
    cmpl    %r15d, %r14d
    jge     .Lap_nl_done
    movslq  %r14d, %rax
    movl    (%rbx,%rax,4), %eax
    leaq    path(%rip), %rdx
    movslq  %r13d, %rcx
    movl    %eax, (%rdx,%rcx,4)
    movl    %eax, %edi
    leal    1(%r13), %esi
    call    .Lap_dfs
    incl    %r14d
    jmp     .Lap_nl
.Lap_nl_done:
.Lap_done:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret

    .bss
    .align  4
path:
    .zero   64
g_n:
    .zero   4
g_bn:
    .zero   4
    .align  8
g_graph:
    .zero   8
g_cs:
    .zero   8
g_res:
    .zero   8
g_resc:
    .zero   8

    .section .note.GNU-stack,"",@progbits
