# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1030. Matrix Cells in Distance Order
    # int** allCellsDistOrder(int rows, int cols, int rCenter, int cCenter,
    #                         int* returnSize, int** returnColumnSizes)
    #
    # 按曼哈顿距离从 0 开始逐层收集：对每个距离值扫描全网格，命中就追加。
    # 这样天然按距离升序，且同距离保持行优先顺序。
    .text
    .globl allCellsDistOrder
allCellsDistOrder:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movl %edi, %r14d
    movl %esi, %r15d
    movl %edx, (%rsp)
    movl %ecx, 4(%rsp)
    movq %r8, 8(%rsp)
    movq %r9, 16(%rsp)
    movl %r14d, %eax
    imull %r15d, %eax
    movl %eax, %r13d
    movslq %r13d, %rdi
    shlq $3, %rdi
    call malloc@PLT
    movq %rax, %r12
    movslq %r13d, %rdi
    shlq $3, %rdi
    call malloc@PLT
    movq %rax, %rbx
    movslq %r13d, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, %rbp
    movl $0, 24(%rsp)
    movl $0, 28(%rsp)
.LallCellsDistOrderod:
    movl %r14d, %eax
    addl %r15d, %eax
    subl $2, %eax
    movl 28(%rsp), %ecx
    cmpl %eax, %ecx
    jg .LallCellsDistOrderodd
    xorl %r8d, %r8d
.LallCellsDistOrderrd:
    cmpl %r14d, %r8d
    jge .LallCellsDistOrderrdd
    xorl %r9d, %r9d
.LallCellsDistOrdercd:
    cmpl %r15d, %r9d
    jge .LallCellsDistOrdercdd
    movl %r8d, %eax
    subl (%rsp), %eax
    movl %eax, %edx
    sarl $31, %edx
    xorl %edx, %eax
    subl %edx, %eax
    movl %r9d, %ecx
    subl 4(%rsp), %ecx
    movl %ecx, %edx
    sarl $31, %edx
    xorl %edx, %ecx
    subl %edx, %ecx
    addl %ecx, %eax
    cmpl 28(%rsp), %eax
    jne .LallCellsDistOrdercn
    movl 24(%rsp), %ecx
    movslq %ecx, %rdx
    movl %r8d, (%r12,%rdx,8)
    movl %r9d, 4(%r12,%rdx,8)
    movl $2, (%rbp,%rdx,4)
    leaq (%r12,%rdx,8), %rax
    movq %rax, (%rbx,%rdx,8)
    incl %ecx
    movl %ecx, 24(%rsp)
.LallCellsDistOrdercn:
    incl %r9d
    jmp .LallCellsDistOrdercd
.LallCellsDistOrdercdd:
    incl %r8d
    jmp .LallCellsDistOrderrd
.LallCellsDistOrderrdd:
    incl 28(%rsp)
    jmp .LallCellsDistOrderod
.LallCellsDistOrderodd:
    movl 24(%rsp), %eax
    movq 8(%rsp), %rcx
    movl %eax, (%rcx)
    movq 16(%rsp), %rcx
    movq %rbp, (%rcx)
    movq %rbx, %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

