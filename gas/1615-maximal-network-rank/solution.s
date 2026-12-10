# LeetCode 1615. Maximal Network Rank
# int maximalNetworkRank(int n, int **roads, int roadsSize, int *roadsColSize)
# rank(a,b) = deg[a] + deg[b] - (a、b 之间是否有边)
# 统计度数并建立邻接矩阵，枚举所有点对取最大值。
#
# System V AMD64 ABI: rdi = n, rsi = roads, edx = roadsSize, rcx = roadsColSize

    .text
    .globl  maximalNetworkRank
    .type   maximalNetworkRank, @function
maximalNetworkRank:
    movl    %edi, %r10d             # n
    movq    %rsi, %r11              # roads
    movl    %edx, %r8d              # roadsSize
    pushq   %rbx
    leaq    mnr_deg(%rip), %r9
    leaq    mnr_adj(%rip), %rbx

    # 清零度数与邻接矩阵
    movq    %r9, %rdi
    xorl    %eax, %eax
    movl    $128, %ecx
    cld
    rep stosl
    movq    %rbx, %rdi
    movl    $4096, %ecx
    rep stosl

    xorl    %ecx, %ecx
.Lmn_build:
    cmpl    %r8d, %ecx
    jge     .Lmn_compute
    movq    (%r11,%rcx,8), %rdx     # 一条边 [a, b]
    movl    (%rdx), %eax            # a
    movl    4(%rdx), %edx           # b

    incl    (%r9,%rax,4)
    incl    (%r9,%rdx,4)

    movl    %eax, %esi
    shll    $7, %esi
    addl    %edx, %esi
    movb    $1, (%rbx,%rsi)
    movl    %edx, %esi
    shll    $7, %esi
    addl    %eax, %esi
    movb    $1, (%rbx,%rsi)

    incl    %ecx
    jmp     .Lmn_build

.Lmn_compute:
    xorl    %esi, %esi              # best = 0
    xorl    %ecx, %ecx              # a
.Lmn_outer:
    cmpl    %r10d, %ecx
    jge     .Lmn_done
    leal    1(%rcx), %edx           # b
.Lmn_inner:
    cmpl    %r10d, %edx
    jge     .Lmn_next_a
    movl    (%r9,%rcx,4), %eax
    addl    (%r9,%rdx,4), %eax

    movl    %ecx, %edi
    shll    $7, %edi
    addl    %edx, %edi
    movzbl  (%rbx,%rdi), %edi
    subl    %edi, %eax

    cmpl    %esi, %eax
    jle     .Lmn_skip
    movl    %eax, %esi
.Lmn_skip:
    incl    %edx
    jmp     .Lmn_inner
.Lmn_next_a:
    incl    %ecx
    jmp     .Lmn_outer

.Lmn_done:
    movl    %esi, %eax
    popq    %rbx
    ret
    .size   maximalNetworkRank, .-maximalNetworkRank

    .bss
    .align  4
mnr_deg:
    .zero   512
mnr_adj:
    .zero   16384

    .section .note.GNU-stack,"",@progbits