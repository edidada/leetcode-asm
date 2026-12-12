# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3402. Minimum Operations to Make Columns Strictly Increasing
    # int minimumOperations(int **grid, int gridSize, int *gridColSize)
    # 对每一列自上而下扫描：若当前值不大于上一行，就把它抬到 上一行 + 1，
    # 累加增量即为该列的代价，所有列求和。
    #
    # System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize
    .text
    .globl minimumOperations
minimumOperations:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %esi, %r12d  # rows
    movl (%rdx), %r13d  # cols
    xorq %rax, %rax  # 总操作数
    xorl %r9d, %r9d  # c
.LminimumOperationscol:
    cmpl %r13d, %r9d
    jge .LminimumOperationsdone
    movq (%rdi), %r10
    movl (%r10,%r9,4), %ecx  # prev = grid[0][c]
    movl $1, %r11d
.LminimumOperationsrow:
    cmpl %r12d, %r11d
    jge .LminimumOperationsnext_col
    movq (%rdi,%r11,8), %r10
    movl (%r10,%r9,4), %edx  # cur
    cmpl %ecx, %edx
    jg .LminimumOperationsok
    leal 1(%rcx), %ebx  # want = prev + 1
    movl %ebx, %ecx
    subl %edx, %ebx  # 需要增加的量
    movslq %ebx, %rbx
    addq %rbx, %rax
    jmp .LminimumOperationsrow_next
.LminimumOperationsok:
    movl %edx, %ecx
.LminimumOperationsrow_next:
    incl %r11d
    jmp .LminimumOperationsrow
.LminimumOperationsnext_col:
    incl %r9d
    jmp .LminimumOperationscol
.LminimumOperationsdone:
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

