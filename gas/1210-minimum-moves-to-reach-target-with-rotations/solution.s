# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1210. Minimum Moves to Reach Target with Rotations
    # int minimumMoves(int** grid, int gridSize, int* gridColSize)
    #
    # BFS 状态 (r, c, o)：蛇占两格。
    #   o=0 水平：占 (r,c) 与 (r,c+1)
    #   o=1 垂直：占 (r-1,c) 与 (r,c)   ← 记为「底行」
    # 移动：水平只能右移；垂直只能下移；两种旋转都以端点为轴，落到相邻行/列。
    .bss
    .balign 16
d_tab:
    .zero 20000 * 4
q_tab:
    .zero 20000 * 4
    .text
    .globl minimumMoves
minimumMoves:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r15d  # n
    movl (%rdx), %r14d  # m
    movl %r15d, %r13d
    imull %r14d, %r13d  # P = n*m
    leaq d_tab(%rip), %rdi
    movl %r13d, %ecx
    addl %ecx, %ecx
    movl $-1, %eax
    rep stosl
    leaq d_tab(%rip), %rsi
    leaq q_tab(%rip), %rdi
    movl $0, (%rsi)
    movl $0, (%rdi)
    xorl %r8d, %r8d  # head
    movl $1, %r9d  # tail
.LminimumMovesbfs:
    cmpl %r9d, %r8d
    jge .LminimumMovesfin
    movl (%rdi,%r8,4), %r10d
    incl %r8d
    movl %r10d, %eax
    movl %eax, %ecx
    andl $1, %ecx
    shrl $1, %eax
    xorl %edx, %edx
    divl %r14d  # eax=r, edx=c
    movl %eax, %ebp
    movl %edx, %r12d
    movl (%rsi,%r10,4), %r11d
    incl %r11d
    testl %ecx, %ecx
    jnz .LminimumMovesvert
    # ---- 水平 (r,c)
    leal 2(%r12d), %eax
    cmpl %r14d, %eax
    jge .LminimumMovesh_down
    movq (%rbx,%rbp,8), %rax
    leaq 2(%r12), %rcx
    cmpb $0, (%rax,%rcx,4)
    jne .LminimumMovesh_down
    movl %ebp, %eax
    imull %r14d, %eax
    addl %r12d, %eax
    incl %eax
    addl %eax, %eax
    call .LminimumMovespushst
.LminimumMovesh_down:
    leal 1(%rbp), %eax
    cmpl %r15d, %eax
    jge .LminimumMovesnext
    leal 1(%r12d), %eax
    cmpl %r14d, %eax
    jge .LminimumMovesnext
    movq 8(%rbx,%rbp,8), %rax
    leaq 1(%r12), %rcx
    cmpb $0, (%rax,%r12,4)
    jne .LminimumMovesnext
    cmpb $0, (%rax,%rcx,4)
    jne .LminimumMovesnext
    leal 1(%rbp), %eax
    imull %r14d, %eax
    addl %r12d, %eax
    addl %eax, %eax
    orl $1, %eax
    call .LminimumMovespushst
    leal 1(%rbp), %eax
    imull %r14d, %eax
    addl %r12d, %eax
    incl %eax
    addl %eax, %eax
    orl $1, %eax
    call .LminimumMovespushst
    jmp .LminimumMovesnext
.LminimumMovesvert:
    # ---- 垂直 (r-1,c)-(r,c)
    leal 1(%rbp), %eax
    cmpl %r15d, %eax
    jge .LminimumMovesv_rot
    movq 8(%rbx,%rbp,8), %rax
    cmpb $0, (%rax,%r12,4)
    jne .LminimumMovesv_rot
    leal 1(%rbp), %eax
    imull %r14d, %eax
    addl %r12d, %eax
    addl %eax, %eax
    orl $1, %eax
    call .LminimumMovespushst
.LminimumMovesv_rot:
    leal 1(%r12d), %eax
    cmpl %r14d, %eax
    jge .LminimumMovesnext
    movq (%rbx,%rbp,8), %rax
    leaq 1(%r12), %rcx
    cmpb $0, (%rax,%rcx,4)
    jne .LminimumMovesnext
    movl %ebp, %eax
    imull %r14d, %eax
    addl %r12d, %eax
    addl %eax, %eax
    call .LminimumMovespushst
    leal -1(%rbp), %eax
    testl %eax, %eax
    js .LminimumMovesnext
    movq -8(%rbx,%rbp,8), %rax
    leaq 1(%r12), %rcx
    cmpb $0, (%rax,%rcx,4)
    jne .LminimumMovesnext
    leal -1(%rbp), %eax
    imull %r14d, %eax
    addl %r12d, %eax
    addl %eax, %eax
    call .LminimumMovespushst
.LminimumMovesnext:
    jmp .LminimumMovesbfs
.LminimumMovesfin:
    leal -1(%r15d), %eax
    imull %r14d, %eax
    addl %r14d, %eax
    subl $2, %eax
    addl %eax, %eax
    movl %eax, %ecx
    movl (%rsi,%rcx,4), %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    # eax = 候选状态，r11d = 距离，r9d = tail
.LminimumMovespushst:
    movl %eax, %ecx
    cmpl $-1, (%rsi,%rcx,4)
    jne .LminimumMovespdone
    movl %r11d, (%rsi,%rcx,4)
    movl %ecx, (%rdi,%r9,4)
    incl %r9d
.LminimumMovespdone:
    ret
    .section .note.GNU-stack,"",@progbits

