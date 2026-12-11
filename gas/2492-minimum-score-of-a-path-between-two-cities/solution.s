# LeetCode 2492. Minimum Score of a Path Between Two Cities
# int minScore(int n, int **roads, int roadsSize, int *roadsColSize)
# 从城市 1 出发 BFS，统计所有与可达节点相连的边权最小值。
# 由于可以沿路径往返，答案就是 1 所在连通分量中的最小边权。
#
# System V AMD64 ABI: edi = n, rsi = roads, edx = roadsSize, rcx = roadsColSize

    .text
    .globl  minScore
    .type   minScore, @function
minScore:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r14d             # n
    movl    %edx, %r9d              # roadsSize
    movq    %rsi, %rdx              # roads
    leaq    mns_head(%rip), %rbx
    leaq    mns_to(%rip), %rbp
    leaq    mns_wt(%rip), %r15
    leaq    mns_next(%rip), %r10

    movq    %rbx, %rdi
    movl    %r14d, %ecx
    movl    $-1, %eax
    cld
    rep stosl

    xorl    %r8d, %r8d
.Lms_build:
    cmpl    %r9d, %r8d
    jge     .Lms_built
    movq    (%rdx,%r8,8), %rax
    movl    (%rax), %edi
    movl    4(%rax), %ecx
    movl    8(%rax), %esi
    leal    (%r8,%r8), %eax
    movl    %ecx, (%rbp,%rax,4)
    movl    %esi, (%r15,%rax,4)
    movl    (%rbx,%rdi,4), %r11d
    movl    %r11d, (%r10,%rax,4)
    movl    %eax, (%rbx,%rdi,4)
    incl    %eax
    movl    %edi, (%rbp,%rax,4)
    movl    %esi, (%r15,%rax,4)
    movl    (%rbx,%rcx,4), %r11d
    movl    %r11d, (%r10,%rax,4)
    movl    %eax, (%rbx,%rcx,4)
    incl    %r8d
    jmp     .Lms_build

.Lms_built:
    leaq    mns_vis(%rip), %r11
    leaq    mns_queue(%rip), %r12
    movq    %r11, %rdi
    movl    %r14d, %ecx
    xorl    %eax, %eax
    rep stosb
    movb    $1, 1(%r11)
    movl    $1, (%r12)
    movl    $0x7fffffff, %r13d
    xorl    %r8d, %r8d
    movl    $1, %r9d

.Lms_bfs:
    cmpl    %r9d, %r8d
    jge     .Lms_done
    movl    (%r12,%r8,4), %eax
    incl    %r8d
    movl    (%rbx,%rax,4), %ecx
.Lms_edge:
    cmpl    $-1, %ecx
    je      .Lms_bfs
    movl    (%r15,%rcx,4), %edi
    cmpl    %r13d, %edi
    jge     .Lms_no_min
    movl    %edi, %r13d
.Lms_no_min:
    movl    (%rbp,%rcx,4), %esi
    cmpb    $0, (%r11,%rsi)
    jne     .Lms_edge_next
    movb    $1, (%r11,%rsi)
    movl    %esi, (%r12,%r9,4)
    incl    %r9d
.Lms_edge_next:
    movl    (%r10,%rcx,4), %ecx
    jmp     .Lms_edge

.Lms_done:
    movl    %r13d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minScore, .-minScore

    .bss
    .align  4
mns_head:
    .zero   400020
mns_to:
    .zero   800040
mns_wt:
    .zero   800040
mns_next:
    .zero   800040
mns_queue:
    .zero   400020
mns_vis:
    .zero   100005

    .section .note.GNU-stack,"",@progbits