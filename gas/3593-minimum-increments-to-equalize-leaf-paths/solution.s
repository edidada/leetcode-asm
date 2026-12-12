# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3593. Minimum Increments to Equalize Leaf Paths
    # int minIncrease(int n, int **edges, int edgesSize, int *edgesColSize,
    #                 int *cost, int costSize)
    # 自底向上树形 DP。down[u] 表示从 u 到其子树中叶子的最大路径和（含 u）。
    # 对每个节点，若某个孩子的 down 小于最大值，则只需把这个孩子的 cost
    # 提高一次（提高一个节点即可抬高该子树所有路径），答案加一。
    #
    # System V AMD64 ABI: edi = n, rsi = edges, edx = edgesSize,
    #                     rcx = edgesColSize, r8 = cost, r9 = costSize
    .bss
    .balign 4
inc_head:
    .zero 100005 * 4
inc_to:
    .zero 200005 * 4
inc_next:
    .zero 200005 * 4
inc_parent:
    .zero 100005 * 4
inc_order:
    .zero 100005 * 4
    .balign 8
inc_down:
    .zero 100005 * 8
    .text
    .globl minIncrease
minIncrease:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movl %edi, %r13d  # n
    movq %rsi, %r12  # edges
    movl %edx, %r15d  # edgesSize
    movq %r8, %r14  # cost
    leaq inc_head(%rip), %rbx
    xorl %ecx, %ecx
.LminIncreaseinit_head:
    cmpl %r13d, %ecx
    jge .LminIncreasebuild
    movl $-1, (%rbx,%rcx,4)
    incl %ecx
    jmp .LminIncreaseinit_head
.LminIncreasebuild:
    leaq inc_to(%rip), %r8
    leaq inc_next(%rip), %r9
    xorl %ecx, %ecx
.LminIncreaseedge:
    cmpl %r15d, %ecx
    jge .LminIncreasebfs_init
    movq (%r12,%rcx,8), %rax
    movl (%rax), %edx  # u
    movl 4(%rax), %eax  # v
    leal (%rcx,%rcx,1), %r10d
    leal 1(%r10), %r11d
    movl %eax, (%r8,%r10,4)
    movl (%rbx,%rdx,4), %esi
    movl %esi, (%r9,%r10,4)
    movl %r10d, (%rbx,%rdx,4)
    movl %edx, (%r8,%r11,4)
    movl (%rbx,%rax,4), %esi
    movl %esi, (%r9,%r11,4)
    movl %r11d, (%rbx,%rax,4)
    incl %ecx
    jmp .LminIncreaseedge
.LminIncreasebfs_init:
    leaq inc_parent(%rip), %r10
    leaq inc_order(%rip), %r11
    movl $-1, (%r10)
    movl $0, (%r11)
    movl $0, (%rsp)  # head
    movl $1, 4(%rsp)  # tail
.LminIncreasebfs:
    movl (%rsp), %eax
    cmpl 4(%rsp), %eax
    jge .LminIncreasebfs_done
    movl (%r11,%rax,4), %ecx  # u
    incl %eax
    movl %eax, (%rsp)
    movl (%rbx,%rcx,4), %edx  # ei
.LminIncreaseadj:
    cmpl $-1, %edx
    je .LminIncreasebfs
    movl (%r8,%rdx,4), %esi  # v
    cmpl (%r10,%rcx,4), %esi
    je .LminIncreaseadj_next
    movl %ecx, (%r10,%rsi,4)
    movl 4(%rsp), %eax
    movl %esi, (%r11,%rax,4)
    incl %eax
    movl %eax, 4(%rsp)
.LminIncreaseadj_next:
    movl (%r9,%rdx,4), %edx
    jmp .LminIncreaseadj
.LminIncreasebfs_done:
    leaq inc_down(%rip), %rbp
    xorl %r15d, %r15d  # 答案
    movl 4(%rsp), %eax
    decl %eax
    movl %eax, 32(%rsp)  # 逆序下标
.LminIncreasenode:
    cmpl $0, 32(%rsp)
    jl .LminIncreasedone
    movl 32(%rsp), %ecx
    movl (%r11,%rcx,4), %edx  # u
    movl %edx, 8(%rsp)
    movl $0, 24(%rsp)  # 孩子数量
    movl $0, 28(%rsp)  # 等于最大值的数量
    movq $0, 16(%rsp)  # 最大孩子 down
    movl (%rbx,%rdx,4), %eax
    movl %eax, 12(%rsp)  # ei
.LminIncreasescan:
    movl 12(%rsp), %eax
    cmpl $-1, %eax
    je .LminIncreasescan_done
    movl (%r8,%rax,4), %esi  # v
    cmpl (%r10,%rdx,4), %esi
    je .LminIncreasenext_e
    incl 24(%rsp)
    movq (%rbp,%rsi,8), %rdi
    cmpq 16(%rsp), %rdi
    jle .LminIncreasenot_bigger
    movq %rdi, 16(%rsp)
    movl $1, 28(%rsp)
    jmp .LminIncreasenext_e
.LminIncreasenot_bigger:
    jne .LminIncreasenext_e
    incl 28(%rsp)
.LminIncreasenext_e:
    movl 12(%rsp), %eax
    movl (%r9,%rax,4), %eax
    movl %eax, 12(%rsp)
    jmp .LminIncreasescan
.LminIncreasescan_done:
    movl 24(%rsp), %eax
    subl 28(%rsp), %eax
    addl %eax, %r15d  # 需要提高的孩子数
    movslq (%r14,%rdx,4), %rax
    addq 16(%rsp), %rax
    movq %rax, (%rbp,%rdx,8)
    decl 32(%rsp)
    jmp .LminIncreasenode
.LminIncreasedone:
    movl %r15d, %eax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

