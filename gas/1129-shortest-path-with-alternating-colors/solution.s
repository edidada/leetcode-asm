# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1129. Shortest Path with Alternating Colors
    # int* shortestAlternatingPaths(int n, int** redEdges, int redSize, int* redCol,
    #                              int** blueEdges, int blueSize, int* blueCol, int* returnSize)
    #
    # 状态是 (节点, 最后一条边的颜色)，用两种颜色的邻接矩阵做 BFS。
    .bss
    .balign 8
sap_red:
    .zero 10005 * 1
sap_blue:
    .zero 10005 * 1
sap_dist:
    .zero 205 * 4
sap_q:
    .zero 405 * 4
    .text
    .globl shortestAlternatingPaths
shortestAlternatingPaths:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movl %edi, %r12d
    movq 120(%rsp), %r10  # 第 8 个参数 returnSize
    movq %rsi, (%rsp)  # redEdges
    movl %edx, 8(%rsp)  # redSize
    movq %r8, 16(%rsp)  # blueEdges
    movl %r9d, 24(%rsp)  # blueSize
    movq %r10, 32(%rsp)  # returnSize
    leaq sap_red(%rip), %rbx
    movl $10005, %ecx
    xorl %eax, %eax
    movq %rbx, %rdi
    rep stosb
    leaq sap_blue(%rip), %rbp
    movl $10005, %ecx
    xorl %eax, %eax
    movq %rbp, %rdi
    rep stosb
    # 红色邻接矩阵
    movq (%rsp), %rsi
    movl 8(%rsp), %ecx
    xorl %edx, %edx
.LshortestAlternatingPathsr1:
    cmpl %ecx, %edx
    jge .LshortestAlternatingPathsr1d
    movslq %edx, %rax
    movq (%rsi,%rax,8), %r8
    movl (%r8), %eax
    imull %r12d, %eax
    addl 4(%r8), %eax
    cdqe 
    movb $1, (%rbx,%rax,1)
    incl %edx
    jmp .LshortestAlternatingPathsr1
.LshortestAlternatingPathsr1d:
    # 蓝色邻接矩阵
    movq 16(%rsp), %rsi
    movl 24(%rsp), %ecx
    xorl %edx, %edx
.LshortestAlternatingPathsb1:
    cmpl %ecx, %edx
    jge .LshortestAlternatingPathsb1d
    movslq %edx, %rax
    movq (%rsi,%rax,8), %r8
    movl (%r8), %eax
    imull %r12d, %eax
    addl 4(%r8), %eax
    cdqe 
    movb $1, (%rbp,%rax,1)
    incl %edx
    jmp .LshortestAlternatingPathsb1
.LshortestAlternatingPathsb1d:
    # dist[2n] = -1
    leaq sap_dist(%rip), %r13
    movl %r12d, %eax
    addl %eax, %eax
    movl %eax, %ecx
    movl $-1, %eax
    movq %r13, %rdi
    rep stosl
    movl $0, (%r13)
    movl $0, 4(%r13)
    leaq sap_q(%rip), %r14
    movl $0, (%r14)
    movl $1, 4(%r14)
    xorl %r15d, %r15d
    movl $2, 40(%rsp)  # tail
.LshortestAlternatingPathsbfs:
    movl 40(%rsp), %eax
    cmpl %eax, %r15d
    jge .LshortestAlternatingPathsbfsd
    movslq %r15d, %rax
    movl (%r14,%rax,4), %eax  # state
    movl %eax, %r11d
    shrl $1, %r11d  # v
    andl $1, %eax
    movl %eax, %ecx
    xorl $1, %ecx  # nc
    testl %ecx, %ecx
    jz .LshortestAlternatingPathsred
    movq %rbp, %r9
    jmp .LshortestAlternatingPathsmat
.LshortestAlternatingPathsred:
    movq %rbx, %r9
.LshortestAlternatingPathsmat:
    movslq %r15d, %rax
    movl (%r14,%rax,4), %eax
    movslq %eax, %r10
    movl (%r13,%r10,4), %r10d  # dist[state]
    xorl %r8d, %r8d
.LshortestAlternatingPathsnb:
    cmpl %r12d, %r8d
    jge .LshortestAlternatingPathsnbd
    movl %r11d, %eax
    imull %r12d, %eax
    addl %r8d, %eax
    cdqe 
    cmpb $0, (%r9,%rax,1)
    je .LshortestAlternatingPathsnbn
    movl %r8d, %eax
    addl %eax, %eax
    addl %ecx, %eax
    movslq %eax, %rdx
    cmpl $-1, (%r13,%rdx,4)
    jne .LshortestAlternatingPathsnbn
    leal 1(%r10d), %edx
    movslq %eax, %rsi
    movl %edx, (%r13,%rsi,4)
    movl 40(%rsp), %edx
    movslq %edx, %rsi
    movl %eax, (%r14,%rsi,4)
    incl %edx
    movl %edx, 40(%rsp)
.LshortestAlternatingPathsnbn:
    incl %r8d
    jmp .LshortestAlternatingPathsnb
.LshortestAlternatingPathsnbd:
    incl %r15d
    jmp .LshortestAlternatingPathsbfs
.LshortestAlternatingPathsbfsd:
    movl %r12d, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, %r15
    xorl %ebp, %ebp
.LshortestAlternatingPathsans:
    cmpl %r12d, %ebp
    jge .LshortestAlternatingPathsansd
    movl %ebp, %eax
    addl %eax, %eax
    cdqe 
    movl (%r13,%rax,4), %ecx
    movl 4(%r13,%rax,4), %edx
    cmpl $-1, %ecx
    jne .LshortestAlternatingPathsc1
    movl %edx, %ecx
    jmp .LshortestAlternatingPathsc2
.LshortestAlternatingPathsc1:
    cmpl $-1, %edx
    je .LshortestAlternatingPathsc2
    cmpl %ecx, %edx
    jge .LshortestAlternatingPathsc2
    movl %edx, %ecx
.LshortestAlternatingPathsc2:
    movslq %ebp, %rax
    movl %ecx, (%r15,%rax,4)
    incl %ebp
    jmp .LshortestAlternatingPathsans
.LshortestAlternatingPathsansd:
    movq 32(%rsp), %rax
    movl %r12d, (%rax)
    movq %r15, %rax
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

