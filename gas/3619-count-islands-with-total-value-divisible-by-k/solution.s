# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3619. Count Islands with Total Value Divisible by K
    # int countIslands(int **grid, int gridSize, int *gridColSize, int k)
    # 四连通岛屿：DFS 求每个岛屿的权值和，统计 sum % k == 0 的岛屿数量。
    # 用显式栈避免递归，并额外使用 visited 数组（不修改输入网格）。
    #
    # System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, ecx = k
    .bss
    .balign 8
visited:
    .zero 1000005 * 1
stack:
    .zero 1000005 * 4
    .text
    .globl countIslands
countIslands:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %esi, %r12d  # 行数
    movl (%rdx), %r13d  # 列数
    movq %rdi, %r14  # grid
    movl %ecx, %r15d  # k
    leaq visited(%rip), %rbx
    leaq stack(%rip), %rbp
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, (%rsp)  # total
    movl $0, 4(%rsp)  # 答案
    movq %rbx, %rdi
    xorl %eax, %eax
    movl (%rsp), %ecx
    rep stosb
    xorl %r9d, %r9d  # 当前扫描下标
.LcountIslandscell_loop:
    cmpl (%rsp), %r9d
    jge .LcountIslandsdone
    cmpb $0, (%rbx,%r9,1)
    jne .LcountIslandscell_next
    # 取 (i, j)
    movl %r9d, %eax
    xorl %edx, %edx
    divl %r13d
    movl %eax, %ecx  # i
    movl %edx, %edi  # j
    movq (%r14,%rcx,8), %rax
    cmpl $0, (%rax,%rdi,4)
    jle .LcountIslandscell_next
    # 开始一个岛屿
    movb $1, (%rbx,%r9,1)
    movl %r9d, (%rbp)
    movl $1, %r10d  # 栈顶
    xorq %r11, %r11  # 权值和
.LcountIslandsdfs:
    testl %r10d, %r10d
    jz .LcountIslandsisland_done
    decl %r10d
    movl (%rbp,%r10,4), %esi  # cur
    movl %esi, %eax
    xorl %edx, %edx
    divl %r13d
    movl %eax, %ecx  # i
    movl %edx, %edi  # j
    movq (%r14,%rcx,8), %rax
    movslq (%rax,%rdi,4), %rax
    addq %rax, %r11
    # 上
    testl %ecx, %ecx
    jz .LcountIslandsno_up
    leal -1(%rcx), %r8d
    imull %r13d, %r8d
    addl %edi, %r8d
    cmpb $0, (%rbx,%r8,1)
    jne .LcountIslandsno_up
    movq -8(%r14,%rcx,8), %rax
    cmpl $0, (%rax,%rdi,4)
    jle .LcountIslandsno_up
    movb $1, (%rbx,%r8,1)
    movl %r8d, (%rbp,%r10,4)
    incl %r10d
.LcountIslandsno_up:
    # 下
    leal 1(%rcx), %r8d
    cmpl %r12d, %r8d
    jge .LcountIslandsno_down
    imull %r13d, %r8d
    addl %edi, %r8d
    cmpb $0, (%rbx,%r8,1)
    jne .LcountIslandsno_down
    movq 8(%r14,%rcx,8), %rax
    cmpl $0, (%rax,%rdi,4)
    jle .LcountIslandsno_down
    movb $1, (%rbx,%r8,1)
    movl %r8d, (%rbp,%r10,4)
    incl %r10d
.LcountIslandsno_down:
    # 左
    testl %edi, %edi
    jz .LcountIslandsno_left
    leal -1(%rdi), %r8d
    movl %ecx, %eax
    imull %r13d, %eax
    addl %r8d, %eax
    cmpb $0, (%rbx,%rax,1)
    jne .LcountIslandsno_left
    movq (%r14,%rcx,8), %rdx
    cmpl $0, -4(%rdx,%rdi,4)
    jle .LcountIslandsno_left
    movb $1, (%rbx,%rax,1)
    movl %eax, (%rbp,%r10,4)
    incl %r10d
.LcountIslandsno_left:
    # 右
    leal 1(%rdi), %r8d
    cmpl %r13d, %r8d
    jge .LcountIslandsno_right
    movl %ecx, %eax
    imull %r13d, %eax
    addl %r8d, %eax
    cmpb $0, (%rbx,%rax,1)
    jne .LcountIslandsno_right
    movq (%r14,%rcx,8), %rdx
    cmpl $0, 4(%rdx,%rdi,4)
    jle .LcountIslandsno_right
    movb $1, (%rbx,%rax,1)
    movl %eax, (%rbp,%r10,4)
    incl %r10d
.LcountIslandsno_right:
    jmp .LcountIslandsdfs
.LcountIslandsisland_done:
    movq %r11, %rax
    xorl %edx, %edx
    movl %r15d, %ecx
    divq %rcx
    testq %rdx, %rdx
    jnz .LcountIslandscell_next
    incl 4(%rsp)
.LcountIslandscell_next:
    incl %r9d
    jmp .LcountIslandscell_loop
.LcountIslandsdone:
    movl 4(%rsp), %eax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

