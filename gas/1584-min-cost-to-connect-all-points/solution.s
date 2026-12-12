# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1584. Min Cost to Connect All Points
    # int minCostConnectPoints(int** points, int pointsSize, int* pointsColSize)
    #
    # Prim 最小生成树，曼哈顿距离，O(n^2)。
    .bss
dist84:
    .zero 1005 * 4
used84:
    .zero 1005 * 1
    .text
    .globl minCostConnectPoints
minCostConnectPoints:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rsp, %rbp
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    leaq dist84(%rip), %r13
    leaq used84(%rip), %r14
    # 初始化
    xorl %ecx, %ecx
.LminCostConnectPointsz:
    cmpl %r12d, %ecx
    jge .LminCostConnectPointszd
    movslq %ecx, %rax
    movl $1073741823, (%r13,%rax,4)
    movb $0, (%r14,%rax,1)
    incl %ecx
    jmp .LminCostConnectPointsz
.LminCostConnectPointszd:
    movl $0, (%r13)
    xorl %r15d, %r15d  # 总代价
    xorl %r8d, %r8d  # 已加入点数
.LminCostConnectPointsloop:
    # 找 dist 最小且未使用的点
    movl $-1, %ecx
    movl $1073741823, %r9d
    xorl %edx, %edx
.LminCostConnectPointsf:
    cmpl %r12d, %edx
    jge .LminCostConnectPointsfd
    movslq %edx, %rax
    cmpb $0, (%r14,%rax,1)
    jne .LminCostConnectPointsfn
    movl (%r13,%rax,4), %eax
    cmpl %r9d, %eax
    jge .LminCostConnectPointsfn
    movl %eax, %r9d
    movl %edx, %ecx
.LminCostConnectPointsfn:
    incl %edx
    jmp .LminCostConnectPointsf
.LminCostConnectPointsfd:
    cmpl $-1, %ecx
    je .LminCostConnectPointsdone
    movslq %ecx, %rax
    movb $1, (%r14,%rax,1)
    addl %r9d, %r15d
    incl %r8d
    cmpl %r12d, %r8d
    jge .LminCostConnectPointsdone
    # 用新点松弛
    movl %ecx, (%rbp)
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %r10
    movl (%r10), %r11d
    movl 4(%r10), %r10d
    xorl %edx, %edx
.LminCostConnectPointsupd:
    cmpl %r12d, %edx
    jge .LminCostConnectPointsloop
    movslq %edx, %rax
    cmpb $0, (%r14,%rax,1)
    jne .LminCostConnectPointsun
    movq (%rbx,%rax,8), %r9
    movl (%r9), %eax
    subl %r11d, %eax
    movl %eax, %ecx
    sarl $31, %ecx
    xorl %ecx, %eax
    subl %ecx, %eax  # |dx|
    movl 4(%r9), %esi
    subl %r10d, %esi
    movl %esi, %ecx
    sarl $31, %ecx
    xorl %ecx, %esi
    subl %ecx, %esi  # |dy|
    addl %esi, %eax
    movslq %edx, %rcx
    cmpl (%r13,%rcx,4), %eax
    jge .LminCostConnectPointsun
    movl %eax, (%r13,%rcx,4)
.LminCostConnectPointsun:
    incl %edx
    jmp .LminCostConnectPointsupd
.LminCostConnectPointsdone:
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

