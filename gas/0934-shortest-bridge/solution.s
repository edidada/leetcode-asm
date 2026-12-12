# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 934. Shortest Bridge
    # int shortestBridge(int** grid, int gridSize, int* gridColSize)
    #
    # 先用 DFS（显式栈）把第一座岛的所有格子标成 2，并作为多源 BFS 的起点入队；
    # 之后逐层外扩，第一次碰到值为 1 的格子时的层数就是最短桥长。
    .equ MAXC, 10000
    .bss
    .balign 4
qr:
    .zero 10000 * 4
qc:
    .zero 10000 * 4
sr:
    .zero 10000 * 4
sc:
    .zero 10000 * 4
qtail:
    .zero 1 * 4
    .text
    .globl shortestBridge
shortestBridge:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx  # grid
    movl %esi, %r12d  # n
    movl (%rdx), %r13d  # 列数
    # 找第一座岛的一个 1
    xorl %r9d, %r9d  # 行
.LshortestBridgefindr:
    cmpl %r12d, %r9d
    jge .LshortestBridgezerr
    xorl %r10d, %r10d  # 列
.LshortestBridgefindc:
    cmpl %r13d, %r10d
    jge .LshortestBridgenextr
    movslq %r9d, %rax
    movq (%rbx,%rax,8), %rsi
    movslq %r10d, %rcx
    cmpl $1, (%rsi,%rcx,4)
    je .LshortestBridgefound
    incl %r10d
    jmp .LshortestBridgefindc
.LshortestBridgenextr:
    incl %r9d
    jmp .LshortestBridgefindr
.LshortestBridgefound:
    # 标记并压栈/入队
    movslq %r9d, %rax
    movq (%rbx,%rax,8), %rsi
    movslq %r10d, %rcx
    movl $2, (%rsi,%rcx,4)
    leaq sr(%rip), %rdi
    leaq sc(%rip), %rsi
    movl %r9d, (%rdi)
    movl %r10d, (%rsi)
    leaq qr(%rip), %rdi
    leaq qc(%rip), %rsi
    movl %r9d, (%rdi)
    movl %r10d, (%rsi)
    movl $1, %r14d  # DFS 栈顶
    movl $1, %ebp  # BFS 队列尾
.LshortestBridgedfs:
    testl %r14d, %r14d
    jz .LshortestBridgebfs
    decl %r14d
    movslq %r14d, %rcx
    leaq sr(%rip), %rdi
    movl (%rdi,%rcx,4), %r9d
    leaq sc(%rip), %rsi
    movl (%rsi,%rcx,4), %r10d
    xorl %r8d, %r8d  # 方向
.LshortestBridgedir:
    cmpl $4, %r8d
    jge .LshortestBridgedfs
    movl %r9d, %eax
    movl %r10d, %edx
    cmpl $0, %r8d
    jne .LshortestBridged1
    decl %eax
    jmp .LshortestBridgechk
.LshortestBridged1:
    cmpl $1, %r8d
    jne .LshortestBridged2
    incl %eax
    jmp .LshortestBridgechk
.LshortestBridged2:
    cmpl $2, %r8d
    jne .LshortestBridged3
    decl %edx
    jmp .LshortestBridgechk
.LshortestBridged3:
    incl %edx
.LshortestBridgechk:
    testl %eax, %eax
    js .LshortestBridgednext
    cmpl %r12d, %eax
    jge .LshortestBridgednext
    testl %edx, %edx
    js .LshortestBridgednext
    cmpl %r13d, %edx
    jge .LshortestBridgednext
    movslq %eax, %rcx
    movq (%rbx,%rcx,8), %r11
    movslq %edx, %rcx
    cmpl $1, (%r11,%rcx,4)
    jne .LshortestBridgednext
    movl $2, (%r11,%rcx,4)
    movslq %r14d, %rcx
    leaq sr(%rip), %rdi
    movl %eax, (%rdi,%rcx,4)
    leaq sc(%rip), %rsi
    movl %edx, (%rsi,%rcx,4)
    incl %r14d
    movslq %ebp, %rcx
    leaq qr(%rip), %rdi
    movl %eax, (%rdi,%rcx,4)
    leaq qc(%rip), %rsi
    movl %edx, (%rsi,%rcx,4)
    incl %ebp
.LshortestBridgednext:
    incl %r8d
    jmp .LshortestBridgedir
.LshortestBridgebfs:
    leaq qtail(%rip), %rax
    movl %ebp, (%rax)  # 队列尾 = 岛的大小
    xorl %r14d, %r14d  # head
    movl %ebp, %r15d  # 本层结束位置
    xorl %ebp, %ebp  # 层数
.LshortestBridgelevel:
    cmpl %r15d, %r14d
    jge .LshortestBridgezerr
.LshortestBridgebl:
    cmpl %r15d, %r14d
    jge .LshortestBridgebnext
    movslq %r14d, %rcx
    leaq qr(%rip), %rdi
    movl (%rdi,%rcx,4), %r9d
    leaq qc(%rip), %rsi
    movl (%rsi,%rcx,4), %r10d
    incl %r14d
    xorl %r8d, %r8d
.LshortestBridgebdir:
    cmpl $4, %r8d
    jge .LshortestBridgebl
    movl %r9d, %eax
    movl %r10d, %edx
    cmpl $0, %r8d
    jne .LshortestBridgeb1
    decl %eax
    jmp .LshortestBridgebchk
.LshortestBridgeb1:
    cmpl $1, %r8d
    jne .LshortestBridgeb2
    incl %eax
    jmp .LshortestBridgebchk
.LshortestBridgeb2:
    cmpl $2, %r8d
    jne .LshortestBridgeb3
    decl %edx
    jmp .LshortestBridgebchk
.LshortestBridgeb3:
    incl %edx
.LshortestBridgebchk:
    testl %eax, %eax
    js .LshortestBridgebdnext
    cmpl %r12d, %eax
    jge .LshortestBridgebdnext
    testl %edx, %edx
    js .LshortestBridgebdnext
    cmpl %r13d, %edx
    jge .LshortestBridgebdnext
    movslq %eax, %rcx
    movq (%rbx,%rcx,8), %r11
    movslq %edx, %rcx
    movl (%r11,%rcx,4), %edi
    cmpl $1, %edi
    je .LshortestBridgehit
    cmpl $0, %edi
    jne .LshortestBridgebdnext
    movl $2, (%r11,%rcx,4)
    leaq qtail(%rip), %rsi
    movslq (%rsi), %r11
    leaq qr(%rip), %rdi
    movl %eax, (%rdi,%r11,4)
    leaq qc(%rip), %rdi
    movl %edx, (%rdi,%r11,4)
    incl %r11d
    movl %r11d, (%rsi)
.LshortestBridgebdnext:
    incl %r8d
    jmp .LshortestBridgebdir
.LshortestBridgehit:
    movl %ebp, %eax
    jmp .LshortestBridgeret
.LshortestBridgebnext:
    leaq qtail(%rip), %rax
    movl (%rax), %r15d
    incl %ebp
    jmp .LshortestBridgelevel
.LshortestBridgezerr:
    xorl %eax, %eax
.LshortestBridgeret:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

