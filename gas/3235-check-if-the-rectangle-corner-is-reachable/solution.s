# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3235. Check if the Rectangle Corner Is Reachable
    # bool canReachCorner(int X, int Y, int **circles, int circlesSize, int *circlesColSize)
    # 两个角 (0,0) 与 (X,Y) 被圆盘隔开，当且仅当存在一条由相交圆盘组成的
    # “屏障链”，连接边界弧 left+top 与 right+bottom。用并查集：
    #   - 两个虚拟节点：n 表示 left/top，n+1 表示 right/bottom；
    #   - 圆与 left/top 相交则并入 n，与 right/bottom 相交则并入 n+1；
    #   - 圆心距 <= 半径和时合并两个圆；
    #   - 最后若两个虚拟节点同属一个集合则不可达。
    #
    # System V AMD64 ABI: edi = X, esi = Y, rdx = circles, ecx = circlesSize
    .bss
    .balign 4
uf_parent:
    .zero 1005 * 4
uf_rank:
    .zero 1005 * 4
    .text
    .globl canReachCorner
canReachCorner:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %edi, %r12d  # X
    movl %esi, %r13d  # Y
    movq %rdx, %r14  # circles
    movl %ecx, %r15d  # n
    # 初始化并查集 0 .. n+1
    movl %r15d, %eax
    addl $2, %eax
    xorl %ecx, %ecx
    leaq uf_parent(%rip), %r8
    leaq uf_rank(%rip), %r9
.LcanReachCornerinit:
    cmpl %eax, %ecx
    jge .LcanReachCornerinit_done
    movl %ecx, (%r8,%rcx,4)
    movl $0, (%r9,%rcx,4)
    incl %ecx
    jmp .LcanReachCornerinit
.LcanReachCornerinit_done:
    # 两两合并相交/相切的圆
    xorl %ebp, %ebp  # i = 0
.LcanReachCornerpair_i:
    cmpl %r15d, %ebp
    jge .LcanReachCornerpair_done
    movl $0, (%rsp)  # j = 0
.LcanReachCornerpair_j:
    movl (%rsp), %eax
    cmpl %ebp, %eax
    jge .LcanReachCornerpair_next
    movq (%r14,%rbp,8), %rbx
    movslq (%rbx), %rax  # xi
    movslq 4(%rbx), %rsi  # yi
    movslq 8(%rbx), %rdi  # ri
    movl (%rsp), %r11d
    movq (%r14,%r11,8), %r11
    movslq (%r11), %rcx  # xj
    subq %rcx, %rax
    imulq %rax, %rax
    movslq 4(%r11), %rcx  # yj
    subq %rcx, %rsi
    imulq %rsi, %rsi
    addq %rsi, %rax  # 圆心距平方
    movslq 8(%r11), %rcx  # rj
    addq %rcx, %rdi
    imulq %rdi, %rdi  # 半径和平方
    cmpq %rdi, %rax
    jg .LcanReachCornerpair_no
    movl %ebp, %edi
    movl (%rsp), %esi
    call uf_union
.LcanReachCornerpair_no:
    incl (%rsp)
    jmp .LcanReachCornerpair_j
.LcanReachCornerpair_next:
    incl %ebp
    jmp .LcanReachCornerpair_i
.LcanReachCornerpair_done:
    # 与边界弧相连的圆
    xorl %ebp, %ebp
.LcanReachCornerbound:
    cmpl %r15d, %ebp
    jge .LcanReachCornerbound_done
    movq (%r14,%rbp,8), %rbx
    movslq (%rbx), %r8  # x
    movslq 4(%rbx), %r9  # y
    movslq 8(%rbx), %r10  # r
    # left + top: x - r <= 0 || y + r >= Y
    xorl %ecx, %ecx
    movq %r8, %rax
    subq %r10, %rax
    testq %rax, %rax
    jle .LcanReachCornerstart_true
    movq %r9, %rax
    addq %r10, %rax
    movslq %r13d, %rdx
    cmpq %rdx, %rax
    jl .LcanReachCornerstart_false
.LcanReachCornerstart_true:
    movl $1, %ecx
.LcanReachCornerstart_false:
    movl %ecx, 8(%rsp)
    # right + bottom: x + r >= X || y - r <= 0
    xorl %ecx, %ecx
    movq %r8, %rax
    addq %r10, %rax
    movslq %r12d, %rdx
    cmpq %rdx, %rax
    jge .LcanReachCornerend_true
    movq %r9, %rax
    subq %r10, %rax
    testq %rax, %rax
    jg .LcanReachCornerend_false
.LcanReachCornerend_true:
    movl $1, %ecx
.LcanReachCornerend_false:
    movl %ecx, 12(%rsp)
    cmpl $0, 8(%rsp)
    je .LcanReachCornerno_start
    movl %ebp, %edi
    movl %r15d, %esi
    call uf_union
.LcanReachCornerno_start:
    cmpl $0, 12(%rsp)
    je .LcanReachCornerno_end
    movl %ebp, %edi
    movl %r15d, %esi
    incl %esi
    call uf_union
.LcanReachCornerno_end:
    incl %ebp
    jmp .LcanReachCornerbound
.LcanReachCornerbound_done:
    movl %r15d, %edi
    call uf_find
    movl %eax, %r10d
    movl %r15d, %edi
    incl %edi
    call uf_find
    xorl %ecx, %ecx
    cmpl %eax, %r10d
    setne %cl
    movl %ecx, %eax
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # 查找根节点，带路径减半
uf_find:
    leaq uf_parent(%rip), %r9
.Luf_findfind_loop:
    movl (%r9,%rdi,4), %eax
    cmpl %edi, %eax
    je .Luf_findfind_ret
    movl (%r9,%rax,4), %edx
    movl %edx, (%r9,%rdi,4)
    movl %eax, %edi
    jmp .Luf_findfind_loop
.Luf_findfind_ret:
    ret
    # 按秩合并 edi、esi
uf_union:
    pushq %rbx
    pushq %r12
    movl %edi, %ebx
    movl %esi, %r12d
    movl %ebx, %edi
    call uf_find
    movl %eax, %r10d
    movl %r12d, %edi
    call uf_find
    cmpl %eax, %r10d
    je .Luf_unionunion_done
    leaq uf_rank(%rip), %r9
    leaq uf_parent(%rip), %r8
    movl (%r9,%r10,4), %ecx
    movl (%r9,%rax,4), %edx
    cmpl %edx, %ecx
    jl .Luf_uniona_smaller
    jg .Luf_unionb_smaller
    movl %eax, (%r8,%r10,4)
    incl (%r9,%rax,4)
    jmp .Luf_unionunion_done
.Luf_uniona_smaller:
    movl %eax, (%r8,%r10,4)
    jmp .Luf_unionunion_done
.Luf_unionb_smaller:
    movl %r10d, (%r8,%rax,4)
.Luf_unionunion_done:
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

