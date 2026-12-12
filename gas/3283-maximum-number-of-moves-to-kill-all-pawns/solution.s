# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3283. Maximum Number of Moves to Kill All Pawns
    # int maxMoves(int kx, int ky, int **positions, int positionsSize,
    #              int *positionsColSize)
    # 先对起点和每个兵做 BFS 求骑士最短距离，再按已吃兵数奇偶做位掩码极小极大 DP：
    # Alice 最大化总步数，Bob 最小化。
    #
    # System V AMD64 ABI: edi = kx, esi = ky, rdx = positions,
    #                     ecx = positionsSize, r8 = positionsColSize, 返回值 eax
    .bss
    .balign 16
mt_ptsx:
    .zero 16 * 4
mt_ptsy:
    .zero 16 * 4
mt_dist:
    .zero 256 * 4
mt_vis:
    .zero 2601 * 1
mt_dgrid:
    .zero 2601 * 4
mt_queue:
    .zero 2601 * 4
mt_memo:
    .zero 524288 * 4
mt_s:
    .zero 1 * 4
mt_n:
    .zero 1 * 4
mt_nd:
    .zero 1 * 4
mt_full:
    .zero 1 * 4
mt_alice:
    .zero 1 * 4
    .section .rodata
mt_dx:
    .byte 1, 2, 2, 1, -1, -2, -2, -1
mt_dy:
    .byte 2, 1, -1, -2, -2, -1, 1, 2
    .text
    # BFS：edi = 源点编号，填充 mt_dist 的第 s 行
bfs:
    pushq %rbx
    pushq %rbp
    movl %edi, mt_s(%rip)
    leaq mt_vis(%rip), %rdi
    xorl %eax, %eax
    movl $2601, %ecx
    rep stosb
    leaq mt_ptsx(%rip), %r8
    leaq mt_ptsy(%rip), %r9
    movl mt_s(%rip), %eax
    movl (%r8,%rax,4), %ebx
    movl (%r9,%rax,4), %ebp
    imull $51, %ebp, %eax
    addl %ebx, %eax  # 起点格子
    leaq mt_queue(%rip), %rdi
    leaq mt_vis(%rip), %rsi
    leaq mt_dgrid(%rip), %r11
    movl %eax, (%rdi)
    movb $1, (%rsi,%rax,1)
    movl $0, (%r11,%rax,4)
    xorl %r8d, %r8d  # head
    movl $1, %r9d  # tail
.Lbfsloop:
    cmpl %r9d, %r8d
    jge .Lbfsdone
    movslq (%rdi,%r8,4), %r10
    incl %r8d
    movl %r10d, %eax
    xorl %edx, %edx
    movl $51, %ecx
    divl %ecx
    movl %eax, %ebx  # r
    movl %edx, %ebp  # c
    movl (%r11,%r10,4), %eax
    incl %eax
    movl %eax, mt_nd(%rip)
    xorl %ecx, %ecx
.Lbfsmv:
    cmpl $8, %ecx
    jge .Lbfsnext_v
    leaq mt_dy(%rip), %rax
    movsbl (%rax,%rcx,1), %eax
    addl %ebx, %eax
    cmpl $0, %eax
    jl .Lbfsmv_next
    cmpl $50, %eax
    jg .Lbfsmv_next
    leaq mt_dx(%rip), %rdx
    movsbl (%rdx,%rcx,1), %edx
    addl %ebp, %edx
    cmpl $0, %edx
    jl .Lbfsmv_next
    cmpl $50, %edx
    jg .Lbfsmv_next
    imull $51, %eax, %eax
    addl %edx, %eax
    cmpb $0, (%rsi,%rax,1)
    jne .Lbfsmv_next
    movb $1, (%rsi,%rax,1)
    movl mt_nd(%rip), %edx
    movl %edx, (%r11,%rax,4)
    movl %eax, (%rdi,%r9,4)
    incl %r9d
.Lbfsmv_next:
    incl %ecx
    jmp .Lbfsmv
.Lbfsnext_v:
    jmp .Lbfsloop
.Lbfsdone:
    movl mt_s(%rip), %eax
    shll $4, %eax
    movl %eax, %esi
    leaq mt_dist(%rip), %rdi
    leaq mt_ptsx(%rip), %r8
    leaq mt_ptsy(%rip), %r9
    movl mt_n(%rip), %edx
    incl %edx
    xorl %ecx, %ecx
.Lbfsfill:
    cmpl %edx, %ecx
    jge .Lbfsret
    movl (%r8,%rcx,4), %eax
    movl (%r9,%rcx,4), %ebx
    imull $51, %ebx, %ebx
    addl %ebx, %eax
    movl (%r11,%rax,4), %eax
    movl %esi, %ebx
    addl %ecx, %ebx
    movl %eax, (%rdi,%rbx,4)
    incl %ecx
    jmp .Lbfsfill
.Lbfsret:
    popq %rbp
    popq %rbx
    ret
    .globl maxMoves
maxMoves:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %ecx, %r12d  # n
    testl %r12d, %r12d
    jg .LmaxMovesgo
    xorl %eax, %eax
    jmp .LmaxMovesout
.LmaxMovesgo:
    leaq mt_ptsx(%rip), %r8
    leaq mt_ptsy(%rip), %r9
    movl %edi, (%r8)  # 起点
    movl %esi, (%r9)
    xorl %ecx, %ecx
.LmaxMovesfill_pts:
    cmpl %r12d, %ecx
    jge .LmaxMovesfill_done
    movq (%rdx,%rcx,8), %rax
    movl (%rax), %esi
    movl 4(%rax), %edi
    leal 1(%ecx), %r10d
    movl %esi, (%r8,%r10,4)
    movl %edi, (%r9,%r10,4)
    incl %ecx
    jmp .LmaxMovesfill_pts
.LmaxMovesfill_done:
    movl %r12d, mt_n(%rip)
    xorl %ebx, %ebx
.LmaxMovesbfs_all:
    cmpl %r12d, %ebx
    jg .LmaxMovesdp_setup
    movl %ebx, %edi
    call bfs
    incl %ebx
    jmp .LmaxMovesbfs_all
.LmaxMovesdp_setup:
    movl $1, %eax
    movl %r12d, %ecx
    shll %cl, %eax
    movl %eax, mt_full(%rip)
    leaq mt_memo(%rip), %rdi
    xorl %eax, %eax
    movl mt_full(%rip), %ecx
    shll $4, %ecx
    rep stosl
    movl mt_full(%rip), %r13d
    subl $2, %r13d  # 全捕获状态（full-1）作为 0 基态保留
.LmaxMovesmask_loop:
    cmpl $-1, %r13d
    jl .LmaxMovesdp_done
    # popcount(mask) 奇偶 -> alice 标志（偶数时为 Alice）
    movl %r13d, %eax
    xorl %ecx, %ecx
.LmaxMovespopc:
    testl %eax, %eax
    jz .LmaxMovespopc_done
    movl %eax, %edx
    andl $1, %edx
    addl %edx, %ecx
    shrl $1, %eax
    jmp .LmaxMovespopc
.LmaxMovespopc_done:
    andl $1, %ecx
    xorl $1, %ecx
    movl %ecx, mt_alice(%rip)
    xorl %r14d, %r14d  # cur
.LmaxMovescur_loop:
    cmpl %r12d, %r14d
    jg .LmaxMovesnext_mask
    movl $1000000000, %r15d
    cmpl $0, mt_alice(%rip)
    je .LmaxMovesbest_ready
    movl $-1000000000, %r15d
.LmaxMovesbest_ready:
    xorl %ebp, %ebp
.LmaxMovesp_loop:
    cmpl %r12d, %ebp
    jge .LmaxMovesp_done
    btl %ebp, %r13d
    jc .LmaxMovesp_next
    movl %r14d, %eax
    shll $4, %eax
    addl %ebp, %eax
    incl %eax
    leaq mt_dist(%rip), %r8
    movslq %eax, %rax
    movl (%r8,%rax,4), %edx
    movl $1, %eax
    movl %ebp, %ecx
    shll %cl, %eax
    orl %r13d, %eax
    shll $4, %eax
    addl %ebp, %eax
    incl %eax
    leaq mt_memo(%rip), %r8
    movslq %eax, %rax
    addl (%r8,%rax,4), %edx
    cmpl $0, mt_alice(%rip)
    jne .LmaxMovesis_max
    cmpl %r15d, %edx
    jge .LmaxMovesp_next
    movl %edx, %r15d
    jmp .LmaxMovesp_next
.LmaxMovesis_max:
    cmpl %r15d, %edx
    jle .LmaxMovesp_next
    movl %edx, %r15d
.LmaxMovesp_next:
    incl %ebp
    jmp .LmaxMovesp_loop
.LmaxMovesp_done:
    movl %r13d, %eax
    shll $4, %eax
    addl %r14d, %eax
    leaq mt_memo(%rip), %r8
    movslq %eax, %rax
    movl %r15d, (%r8,%rax,4)
    incl %r14d
    jmp .LmaxMovescur_loop
.LmaxMovesnext_mask:
    decl %r13d
    jmp .LmaxMovesmask_loop
.LmaxMovesdp_done:
    leaq mt_memo(%rip), %r8
    movl (%r8), %eax
.LmaxMovesout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

