# LeetCode 886. Possible Bipartition
# int possibleBipartition(int n, int **dislikes, int dislikesSize,
#                         int *dislikesColSize)
#
# 邻接表建无向图，逐点 BFS 二染色；相邻点同色即不可能。
#
# System V AMD64 ABI: edi = n, rsi = dislikes, edx = dislikesSize, rcx = dislikesColSize

    .text
    .globl  possibleBipartition
    .type   possibleBipartition, @function
possibleBipartition:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rsi, %rbx              # dislikes
    movl    %edi, %r12d             # n
    movl    %edx, %r13d             # dislikesSize

    leaq    head(%rip), %rdi
    leaq    color(%rip), %rsi
    movl    %r12d, %ecx
    incl    %ecx
    movl    $-1, %eax
.Lpb_idx:
    testl   %ecx, %ecx
    jz      .Lpb_ixd
    movl    %eax, (%rdi)
    movl    $0, (%rsi)
    addq    $4, %rdi
    addq    $4, %rsi
    decl    %ecx
    jmp     .Lpb_idx
.Lpb_ixd:
    leaq    enxt(%rip), %r14
    leaq    eto(%rip), %r15
    xorl    %ebp, %ebp
    xorl    %ecx, %ecx
.Lpb_edge:
    cmpl    %r13d, %ecx
    jge     .Lpb_edged
    movslq  %ecx, %rax
    movq    (%rbx,%rax,8), %rsi
    movl    (%rsi), %r8d            # u
    movl    4(%rsi), %r9d           # v
    leaq    head(%rip), %rdi
    # u -> v
    movslq  %r8d, %rax
    movl    (%rdi,%rax,4), %edx
    movl    %ebp, %eax
    movl    %edx, (%r14,%rax,4)
    movl    %r9d, (%r15,%rax,4)
    movslq  %r8d, %rax
    movl    %ebp, (%rdi,%rax,4)
    incl    %ebp
    # v -> u
    movslq  %r9d, %rax
    movl    (%rdi,%rax,4), %edx
    movl    %ebp, %eax
    movl    %edx, (%r14,%rax,4)
    movl    %r8d, (%r15,%rax,4)
    movslq  %r9d, %rax
    movl    %ebp, (%rdi,%rax,4)
    incl    %ebp
    incl    %ecx
    jmp     .Lpb_edge
.Lpb_edged:
    movl    $1, %r13d
.Lpb_node:
    cmpl    %r12d, %r13d
    jg      .Lpb_yes
    leaq    color(%rip), %rdi
    movslq  %r13d, %rax
    cmpl    $0, (%rdi,%rax,4)
    jne     .Lpb_nextnode
    movl    $1, (%rdi,%rax,4)
    leaq    queue(%rip), %rsi
    movl    %r13d, (%rsi)
    movl    $1, %r9d                # 队尾
    xorl    %r10d, %r10d            # 队头
.Lpb_bfs:
    cmpl    %r9d, %r10d
    jge     .Lpb_nextnode
    movslq  %r10d, %rax
    movl    (%rsi,%rax,4), %r11d    # u
    incl    %r10d
    leaq    head(%rip), %rdi
    movslq  %r11d, %rax
    movl    (%rdi,%rax,4), %edx
.Lpb_ne:
    cmpl    $-1, %edx
    je      .Lpb_bfs
    leaq    eto(%rip), %r8
    movslq  %edx, %rax
    movl    (%r8,%rax,4), %ecx      # v
    leaq    enxt(%rip), %r8
    movslq  %edx, %rax
    movl    (%r8,%rax,4), %edx      # 游标前进
    leaq    color(%rip), %rdi
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %r8d     # color[v]
    testl   %r8d, %r8d
    jnz     .Lpb_chk
    movslq  %r11d, %rax
    movl    (%rdi,%rax,4), %eax     # color[u]
    movl    $3, %r8d
    subl    %eax, %r8d              # 3 - color[u]
    movslq  %ecx, %rax
    movl    %r8d, (%rdi,%rax,4)
    movslq  %r9d, %rax
    movl    %ecx, (%rsi,%rax,4)
    incl    %r9d
    jmp     .Lpb_ne
.Lpb_chk:
    movslq  %r11d, %rax
    movl    (%rdi,%rax,4), %eax
    cmpl    %eax, %r8d
    je      .Lpb_no
    jmp     .Lpb_ne
.Lpb_nextnode:
    incl    %r13d
    jmp     .Lpb_node
.Lpb_yes:
    movl    $1, %eax
    jmp     .Lpb_out
.Lpb_no:
    xorl    %eax, %eax
.Lpb_out:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   possibleBipartition, .-possibleBipartition

    .bss
    .align  4
head:
    .zero   4004
enxt:
    .zero   80000
eto:
    .zero   80000
color:
    .zero   4004
queue:
    .zero   4004

    .section .note.GNU-stack,"",@progbits