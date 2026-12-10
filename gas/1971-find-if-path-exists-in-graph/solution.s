# LeetCode 1971. Find if Path Exists in Graph
# bool validPath(int n, int **edges, int edgesSize, int *edgesColSize,
#                int source, int destination)
# 并查集：把每条边的两个端点合并，最后判断 source 与 destination 是否同属一个集合。
# 使用路径减半（path halving）压缩路径。
#
# System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
#                     rcx = edgesColSize, r8d = source, r9d = destination

    .text
    .globl  validPath
    .type   validPath, @function
validPath:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %r8d, %r12d             # source
    movl    %r9d, %r13d             # destination
    movl    %edx, %r15d             # edgesSize
    leaq    uf_parent(%rip), %r11

    xorl    %eax, %eax              # 初始化 parent[i] = i
.Lvp_init:
    cmpl    %edi, %eax
    jge     .Lvp_init_done
    movl    %eax, (%r11,%rax,4)
    incl    %eax
    jmp     .Lvp_init
.Lvp_init_done:
    xorl    %r10d, %r10d            # 边下标

.Lvp_edge:
    cmpl    %r15d, %r10d
    jge     .Lvp_query
    movq    (%rsi,%r10,8), %rcx     # 边 [u, v]
    movl    (%rcx), %eax            # u
    movl    4(%rcx), %ebx           # v
    call    .Lvp_find
    movl    %eax, %r14d             # root(u)
    movl    %ebx, %eax
    call    .Lvp_find
    cmpl    %eax, %r14d
    je      .Lvp_next_edge
    movl    %eax, (%r11,%r14,4)     # parent[root(u)] = root(v)
.Lvp_next_edge:
    incl    %r10d
    jmp     .Lvp_edge

.Lvp_query:
    movl    %r12d, %eax
    call    .Lvp_find
    movl    %eax, %r14d
    movl    %r13d, %eax
    call    .Lvp_find
    cmpl    %eax, %r14d
    sete    %al
    movzbl  %al, %eax
    jmp     .Lvp_ret

# 查找 x 所在集合的根；入参 eax，返回 eax
.Lvp_find:
    movl    (%r11,%rax,4), %ecx
    cmpl    %eax, %ecx
    je      .Lvp_find_ret
    movl    (%r11,%rcx,4), %edx
    movl    %edx, (%r11,%rax,4)     # 路径减半
    movl    %edx, %eax
    jmp     .Lvp_find
.Lvp_find_ret:
    ret

.Lvp_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   validPath, .-validPath

    .bss
    .align  4
uf_parent:
    .zero   800020

    .section .note.GNU-stack,"",@progbits