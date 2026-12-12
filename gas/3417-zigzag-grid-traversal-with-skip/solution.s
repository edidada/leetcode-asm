# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3417. Zigzag Grid Traversal With Skip
    # int *zigzagTraversal(int **grid, int gridSize, int *gridColSize, int *returnSize)
    # 按之字形顺序遍历（偶数行从左到右，奇数行从右到左），
    # 只收集遍历序号为偶数的格子，结果写入静态缓冲区。
    #
    # System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
    #                     rcx = returnSize
    .bss
    .balign 4
zigzag_buffer:
    .zero 10000 * 4
    .text
    .globl zigzagTraversal
zigzagTraversal:
    pushq %rbx
    pushq %r12
    pushq %rcx  # 保存 returnSize 指针
    leaq zigzag_buffer(%rip), %r12
    xorl %r8d, %r8d  # 行号
    xorl %r9d, %r9d  # 遍历序号，决定是否收集
    xorl %r10d, %r10d  # 输出个数
.LzigzagTraversalrow:
    cmpl %esi, %r8d
    jge .LzigzagTraversaldone
    movq (%rdi,%r8,8), %rax  # 当前行指针
    movl (%rdx,%r8,4), %r11d  # 当前行列数
    testl $1, %r8d
    jnz .LzigzagTraversalreverse
    xorl %ecx, %ecx  # 从左到右
.LzigzagTraversalforward:
    cmpl %r11d, %ecx
    jge .LzigzagTraversalnext_row
    testl $1, %r9d
    jnz .LzigzagTraversalforward_skip
    movl (%rax,%rcx,4), %ebx
    movl %ebx, (%r12,%r10,4)
    incl %r10d
.LzigzagTraversalforward_skip:
    incl %r9d
    incl %ecx
    jmp .LzigzagTraversalforward
.LzigzagTraversalreverse:
    leal -1(%r11), %ecx  # 从右到左
.LzigzagTraversalreverse_loop:
    cmpl $0, %ecx
    jl .LzigzagTraversalnext_row
    testl $1, %r9d
    jnz .LzigzagTraversalreverse_skip
    movl (%rax,%rcx,4), %ebx
    movl %ebx, (%r12,%r10,4)
    incl %r10d
.LzigzagTraversalreverse_skip:
    incl %r9d
    decl %ecx
    jmp .LzigzagTraversalreverse_loop
.LzigzagTraversalnext_row:
    incl %r8d
    jmp .LzigzagTraversalrow
.LzigzagTraversaldone:
    movq (%rsp), %rax  # returnSize 指针
    movl %r10d, (%rax)
    leaq zigzag_buffer(%rip), %rax
    popq %rcx
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

