# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1091. Shortest Path in Binary Matrix
    # int shortestPathBinaryMatrix(int** grid, int gridSize, int* gridColSize)
    #
    # 从 (0,0) 出发做八方向 BFS，队列里存打包后的 r*cols+c，dist 数组记录步数。
    .bss
    .balign 4
sp_queue:
    .zero 10005 * 4
sp_dist:
    .zero 10005 * 4
    .text
    .globl shortestPathBinaryMatrix
shortestPathBinaryMatrix:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %r13d
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, (%rsp)
    decl %eax
    movl %eax, 32(%rsp)
    movq %rbx, %rax
    movq (%rbx), %rsi
    cmpl $0, (%rsi)
    jne .LshortestPathBinaryMatrixbad
    movl %r12d, %ecx
    decl %ecx
    movslq %ecx, %rcx
    movq (%rax,%rcx,8), %rdi
    movslq %r13d, %rcx
    decq %rcx
    cmpl $0, (%rdi,%rcx,4)
    jne .LshortestPathBinaryMatrixbad
    leaq sp_dist(%rip), %rdi
    movl $-1, %eax
    movl (%rsp), %ecx
    rep stosl
    leaq sp_queue(%rip), %r14
    leaq sp_dist(%rip), %r15
    movl $0, (%r14)
    movl $1, (%r15)
    movl $0, %r8d
    movl $1, %r9d
.LshortestPathBinaryMatrixbfs:
    cmpl %r9d, %r8d
    jge .LshortestPathBinaryMatrixbad
    movslq %r8d, %rax
    movl (%r14,%rax,4), %eax
    incl %r8d
    movl %eax, 8(%rsp)
    movl %eax, %ebp
    xorl %edx, %edx
    movl %ebp, %eax
    divl %r13d
    movl %eax, 16(%rsp)
    movl %edx, 20(%rsp)
    movslq %ebp, %rcx
    movl (%r15,%rcx,4), %r10d
    incl %r10d
    movl %r10d, 24(%rsp)
    cmpl 32(%rsp), %ebp
    je .LshortestPathBinaryMatrixdone
    movl $-1, %r11d
.LshortestPathBinaryMatrixdr:
    cmpl $1, %r11d
    jg .LshortestPathBinaryMatrixdrd
    movl $-1, %esi
.LshortestPathBinaryMatrixdc:
    cmpl $1, %esi
    jg .LshortestPathBinaryMatrixdcd
    movl 16(%rsp), %eax
    addl %r11d, %eax
    js .LshortestPathBinaryMatrixskip
    cmpl %r12d, %eax
    jge .LshortestPathBinaryMatrixskip
    movl 20(%rsp), %ecx
    addl %esi, %ecx
    js .LshortestPathBinaryMatrixskip
    cmpl %r13d, %ecx
    jge .LshortestPathBinaryMatrixskip
    movl %eax, %edx
    imull %r13d, %edx
    addl %ecx, %edx
    movslq %edx, %rdx
    cmpl $-1, (%r15,%rdx,4)
    jne .LshortestPathBinaryMatrixskip
    movslq %eax, %rax
    movq (%rbx,%rax,8), %rax
    movslq %ecx, %rcx
    cmpl $0, (%rax,%rcx,4)
    jne .LshortestPathBinaryMatrixskip
    movl 24(%rsp), %ecx
    movl %ecx, (%r15,%rdx,4)
    movslq %r9d, %rax
    movl %edx, (%r14,%rax,4)
    incl %r9d
.LshortestPathBinaryMatrixskip:
    incl %esi
    jmp .LshortestPathBinaryMatrixdc
.LshortestPathBinaryMatrixdcd:
    incl %r11d
    jmp .LshortestPathBinaryMatrixdr
.LshortestPathBinaryMatrixdrd:
    jmp .LshortestPathBinaryMatrixbfs
.LshortestPathBinaryMatrixdone:
    movslq %ebp, %rcx
    movl (%r15,%rcx,4), %eax
    jmp .LshortestPathBinaryMatrixret
.LshortestPathBinaryMatrixbad:
    movl $-1, %eax
.LshortestPathBinaryMatrixret:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

