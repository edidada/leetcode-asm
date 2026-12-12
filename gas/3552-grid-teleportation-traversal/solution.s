# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3552. Grid Teleportation Traversal
    # int minMoves(char **grid, int gridSize, int *gridColSize)
    # 0-1 BFS：四方向移动代价 1，同字母传送代价 0。每个字母只使用一次。
    # 传送门位置用 26 个链表预处理；双端队列用环形数组实现。
    #
    # System V AMD64 ABI:
    #   rdi = grid, esi = gridSize, rdx = gridColSize
    .section .rodata
mt_dr:
    .byte -1, 1, 0, 0
mt_dc:
    .byte 0, 0, -1, 1
    .bss
    .balign 4
mt_dist:
    .zero 1000000 * 4
mt_next:
    .zero 1000000 * 4
mt_dq:
    .zero 4194304 * 4
mt_phead:
    .zero 26 * 4
    .balign 1
mt_used:
    .zero 26 * 1
    .text
    .globl minMoves
minMoves:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12  # grid
    movl %esi, %r13d  # m
    movl (%rdx), %r14d  # n
    movl %r13d, %eax
    imull %r14d, %eax
    movl %eax, %r15d  # V
    leaq mt_dist(%rip), %rbx
    leaq mt_dq(%rip), %rbp
    # dist 初始化为无穷大
    xorl %ecx, %ecx
.LminMovescd:
    cmpl %r15d, %ecx
    jge .LminMovescd_done
    movl $1061109567, (%rbx,%rcx,4)
    incl %ecx
    jmp .LminMovescd
.LminMovescd_done:
    # 传送链表头与使用标记
    leaq mt_phead(%rip), %r8
    leaq mt_used(%rip), %r9
    xorl %ecx, %ecx
.LminMovesci:
    cmpl $26, %ecx
    jge .LminMovesci_done
    movl $-1, (%r8,%rcx,4)
    movb $0, (%r9,%rcx,1)
    incl %ecx
    jmp .LminMovesci
.LminMovesci_done:
    # 构建每个字母的位置链表
    xorl %r8d, %r8d  # r
.LminMovesbrow:
    cmpl %r13d, %r8d
    jge .LminMovesbdone
    movslq %r8d, %rax
    movq (%r12,%rax,8), %r10
    movl %r8d, %r11d
    imull %r14d, %r11d  # r * n
    xorl %r9d, %r9d  # c
.LminMovesbcol:
    cmpl %r14d, %r9d
    jge .LminMovesbnext
    movslq %r9d, %rax
    movzbl (%r10,%rax,1), %edx
    cmpl $65, %edx
    jb .LminMovesbskip
    cmpl $90, %edx
    ja .LminMovesbskip
    subl $65, %edx
    leal (%r11d,%r9d,1), %eax  # flat index
    movslq %eax, %rax
    leaq mt_next(%rip), %rcx
    leaq mt_phead(%rip), %rdi
    movl (%rdi,%rdx,4), %esi
    movl %esi, (%rcx,%rax,4)
    movl %eax, (%rdi,%rdx,4)
.LminMovesbskip:
    incl %r9d
    jmp .LminMovesbcol
.LminMovesbnext:
    incl %r8d
    jmp .LminMovesbrow
.LminMovesbdone:
    # 0-1 BFS
    movl $0, (%rbx)
    movl $0, (%rsp)  # head
    movl $1, 8(%rsp)  # tail
    movl $0, (%rbp)
.LminMovesbfs:
    movl (%rsp), %eax
    cmpl 8(%rsp), %eax
    je .LminMovesnot_found
    movl %eax, %ecx
    andl $4194303, %ecx
    movl (%rbp,%rcx,4), %r10d  # 当前格
    incl %eax
    movl %eax, (%rsp)
    movslq %r10d, %rcx
    movl (%rbx,%rcx,4), %r11d  # d
    movl %r10d, %eax
    xorl %edx, %edx
    divl %r14d  # eax = i, edx = j
    movl %eax, %r8d
    movl %edx, %r9d
    # 到达终点
    leal -1(%r13d), %eax
    cmpl %eax, %r8d
    jne .LminMovesnot_goal
    leal -1(%r14d), %eax
    cmpl %eax, %r9d
    jne .LminMovesnot_goal
    movl %r11d, %eax
    jmp .LminMovesret
.LminMovesnot_goal:
    # 传送门
    movslq %r8d, %rax
    movq (%r12,%rax,8), %rsi
    movslq %r9d, %rax
    movzbl (%rsi,%rax,1), %edx
    cmpl $65, %edx
    jb .LminMovesnoportal
    cmpl $90, %edx
    ja .LminMovesnoportal
    subl $65, %edx
    leaq mt_used(%rip), %rax
    cmpb $0, (%rax,%rdx,1)
    jne .LminMovesnoportal
    movb $1, (%rax,%rdx,1)
    leaq mt_phead(%rip), %rcx
    movl (%rcx,%rdx,4), %eax  # p = 链表头
    leaq mt_next(%rip), %rdi
.LminMovesportal_loop:
    cmpl $-1, %eax
    je .LminMovesnoportal
    movslq %eax, %rcx
    cmpl %r11d, (%rbx,%rcx,4)
    jle .LminMovesportal_next
    movl %r11d, (%rbx,%rcx,4)
    movl (%rsp), %ecx
    decl %ecx
    movl %ecx, (%rsp)
    andl $4194303, %ecx
    movl %eax, (%rbp,%rcx,4)
.LminMovesportal_next:
    movslq %eax, %rcx
    movl (%rdi,%rcx,4), %eax
    jmp .LminMovesportal_loop
.LminMovesnoportal:
    xorl %edx, %edx  # 方向下标
.LminMovesnb:
    cmpl $4, %edx
    jge .LminMovesbfs
    leaq mt_dr(%rip), %rax
    movsbl (%rax,%rdx,1), %ecx
    addl %r8d, %ecx  # ni
    leaq mt_dc(%rip), %rax
    movsbl (%rax,%rdx,1), %esi
    addl %r9d, %esi  # nj
    cmpl $0, %ecx
    jl .LminMovesnbnext
    cmpl %r13d, %ecx
    jge .LminMovesnbnext
    cmpl $0, %esi
    jl .LminMovesnbnext
    cmpl %r14d, %esi
    jge .LminMovesnbnext
    movl %ecx, %eax
    imull %r14d, %eax
    addl %esi, %eax
    movl %eax, %edi  # 新格子编号
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rax
    movslq %esi, %rcx
    cmpb $35, (%rax,%rcx,1)
    je .LminMovesnbnext
    movslq %edi, %rcx
    leal 1(%r11d), %eax
    cmpl (%rbx,%rcx,4), %eax
    jge .LminMovesnbnext
    movl %eax, (%rbx,%rcx,4)
    movl 8(%rsp), %ecx
    movl %ecx, %esi
    andl $4194303, %esi
    movl %edi, (%rbp,%rsi,4)
    incl %ecx
    movl %ecx, 8(%rsp)
.LminMovesnbnext:
    incl %edx
    jmp .LminMovesnb
.LminMovesnot_found:
    movl $-1, %eax
.LminMovesret:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

