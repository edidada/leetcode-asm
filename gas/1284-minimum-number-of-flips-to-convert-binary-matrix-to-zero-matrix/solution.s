# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1284. Minimum Number of Flips to Convert Binary Matrix to Zero Matrix
    # int minFlips(int** mat, int matSize, int* matColSize)
    #
    # 状态压成 n*m 位整数，每次翻转某格会同时翻转它和上下左右的邻居。
    # 从初始状态 BFS 到全 0，最多 512 个状态。
    .bss
    .balign 16
dist84:
    .zero 512 * 4
q84:
    .zero 512 * 4
mask84:
    .zero 9 * 4
    .text
    .globl minFlips
minFlips:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d  # rows
    movl (%rdx), %r13d  # cols
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, (%rsp)  # 总格数
    # 初始状态
    xorl %r14d, %r14d  # 状态
    xorl %ecx, %ecx  # r
.LminFlipssr:
    cmpl %r12d, %ecx
    jge .LminFlipsbm
    movq (%rbx,%rcx,8), %rax
    xorl %edx, %edx  # c
.LminFlipssc:
    cmpl %r13d, %edx
    jge .LminFlipssrn
    cmpl $0, (%rax,%rdx,4)
    je .LminFlipsscn
    movl %ecx, %r8d
    imull %r13d, %r8d
    addl %edx, %r8d
    btsl %r8d, %r14d
.LminFlipsscn:
    incl %edx
    jmp .LminFlipssc
.LminFlipssrn:
    incl %ecx
    jmp .LminFlipssr
.LminFlipsbm:
    # 每个格子的翻转掩码
    leaq mask84(%rip), %r15
    xorl %ecx, %ecx  # r
.LminFlipsbmr:
    cmpl %r12d, %ecx
    jge .LminFlipsbfs
    xorl %edx, %edx  # c
.LminFlipsbmc:
    cmpl %r13d, %edx
    jge .LminFlipsbmrn
    movl %ecx, %r9d
    imull %r13d, %r9d
    addl %edx, %r9d  # idx = r*cols + c
    xorl %r8d, %r8d
    btsl %r9d, %r8d  # 自身
    testl %ecx, %ecx
    jz .LminFlipsnoup
    movl %r9d, %r10d
    subl %r13d, %r10d
    btsl %r10d, %r8d  # 上
.LminFlipsnoup:
    movl %ecx, %r10d
    incl %r10d
    cmpl %r12d, %r10d
    jge .LminFlipsnodn
    movl %r9d, %r10d
    addl %r13d, %r10d
    btsl %r10d, %r8d  # 下
.LminFlipsnodn:
    testl %edx, %edx
    jz .LminFlipsnolf
    movl %r9d, %r10d
    decl %r10d
    btsl %r10d, %r8d  # 左
.LminFlipsnolf:
    movl %edx, %r10d
    incl %r10d
    cmpl %r13d, %r10d
    jge .LminFlipsnort
    movl %r9d, %r10d
    incl %r10d
    btsl %r10d, %r8d  # 右
.LminFlipsnort:
    movl %r8d, (%r15,%r9,4)
    incl %edx
    jmp .LminFlipsbmc
.LminFlipsbmrn:
    incl %ecx
    jmp .LminFlipsbmr
.LminFlipsbfs:
    leaq dist84(%rip), %r8
    movl $512, %ecx
    movl $-1, %eax
    movq %r8, %rdi
    rep stosl
    leaq dist84(%rip), %r8
    leaq q84(%rip), %r9
    movslq %r14d, %rax
    movl $0, (%r8,%rax,4)
    movl %r14d, (%r9)
    movl $1, %r10d  # 队列长度
    xorl %r11d, %r11d  # 头
.LminFlipsql:
    cmpl %r10d, %r11d
    jge .LminFlipsfail
    movl (%r9,%r11,4), %ecx
    incl %r11d
    movslq %ecx, %rax
    movl (%r8,%rax,4), %edx  # 当前距离
    testl %ecx, %ecx
    jz .LminFlipsok
    xorl %esi, %esi
.LminFlipsnl:
    cmpl (%rsp), %esi
    jge .LminFlipsql
    leaq mask84(%rip), %r15
    movl (%r15,%rsi,4), %eax
    xorl %ecx, %eax  # 新状态
    movslq %eax, %rdi
    cmpl $-1, (%r8,%rdi,4)
    jne .LminFlipsnn
    leal 1(%rdx), %ebx
    movl %ebx, (%r8,%rdi,4)
    movl %eax, (%r9,%r10,4)
    incl %r10d
.LminFlipsnn:
    incl %esi
    jmp .LminFlipsnl
.LminFlipsok:
    movl %edx, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.LminFlipsfail:
    movl $-1, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

