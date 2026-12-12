# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2192. All Ancestors of a Node in a Directed Acyclic Graph
    # int** getAncestors(int n, int** edges, int edgesSize, int* edgesColSize,
    #                    int* returnSize, int** returnColumnSizes)
    #
    # 从每个节点出发做一次 DFS，能到达的节点都把它记为祖先（位集表示）。
    .bss
ohead92:
    .zero 1005 * 4
nxt92:
    .zero 2005 * 4
to92:
    .zero 2005 * 4
vis92:
    .zero 1005 * 4
stk92:
    .zero 2005 * 4
anc92:
    .zero 16080 * 8
rowp92:
    .zero 1005 * 8
cols92:
    .zero 1005 * 4
pool92:
    .zero 1000005 * 4
    .text
    .globl getAncestors
getAncestors:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movl %edi, %r12d  # n
    movq %rsi, %rbx  # edges
    movl %edx, %r13d  # edgesSize
    movq %r8, %r15  # returnSize
    movq %r9, %rbp  # returnColumnSizes
    movl %r12d, (%r15)
    # 清空
    xorl %ecx, %ecx
.LgetAncestorsz:
    cmpl %r12d, %ecx
    jge .LgetAncestorszd
    movslq %ecx, %rax
    leaq ohead92(%rip), %r9
    movl $-1, (%r9,%rax,4)
    # 位集清零
    movl %ecx, %r10d
    shll $4, %r10d
    leaq anc92(%rip), %r9
    movq $0, (%r9,%r10,8)
    movq $0, 8(%r9,%r10,8)
    movq $0, 16(%r9,%r10,8)
    movq $0, 24(%r9,%r10,8)
    movq $0, 32(%r9,%r10,8)
    movq $0, 40(%r9,%r10,8)
    movq $0, 48(%r9,%r10,8)
    movq $0, 56(%r9,%r10,8)
    movq $0, 64(%r9,%r10,8)
    movq $0, 72(%r9,%r10,8)
    movq $0, 80(%r9,%r10,8)
    movq $0, 88(%r9,%r10,8)
    movq $0, 96(%r9,%r10,8)
    movq $0, 104(%r9,%r10,8)
    movq $0, 112(%r9,%r10,8)
    movq $0, 120(%r9,%r10,8)
    incl %ecx
    jmp .LgetAncestorsz
.LgetAncestorszd:
    # 建出边表
    xorl %ecx, %ecx
.LgetAncestorsb:
    cmpl %r13d, %ecx
    jge .LgetAncestorsbd
    movslq %ecx, %rax
    movq (%rbx,%rax,8), %rdx
    movslq (%rdx), %r8  # from
    movslq 4(%rdx), %r11  # to
    leaq to92(%rip), %r9
    movl %r11d, (%r9,%rax,4)
    leaq ohead92(%rip), %r9
    movl (%r9,%r8,4), %edx
    leaq nxt92(%rip), %r10
    movl %edx, (%r10,%rax,4)
    movl %ecx, (%r9,%r8,4)
    incl %ecx
    jmp .LgetAncestorsb
.LgetAncestorsbd:
    # 逐起点 DFS
    xorl %r14d, %r14d  # u
.LgetAncestorsu:
    cmpl %r12d, %r14d
    jge .LgetAncestorsud
    # 清 visited
    xorl %ecx, %ecx
.LgetAncestorscv:
    cmpl %r12d, %ecx
    jge .LgetAncestorscvd
    movslq %ecx, %rax
    leaq vis92(%rip), %r9
    movl $0, (%r9,%rax,4)
    incl %ecx
    jmp .LgetAncestorscv
.LgetAncestorscvd:
    movslq %r14d, %rax
    leaq vis92(%rip), %r9
    movl $1, (%r9,%rax,4)
    leaq stk92(%rip), %r9
    movl %r14d, (%r9)
    movl $1, %r15d  # 栈顶（个数）
.LgetAncestorsdfs:
    testl %r15d, %r15d
    jz .LgetAncestorsdfsd
    decl %r15d
    leaq stk92(%rip), %r9
    movslq %r15d, %rax
    movl (%r9,%rax,4), %r8d  # x
    leaq ohead92(%rip), %r9
    movslq %r8d, %rax
    movl (%r9,%rax,4), %ecx  # 边下标
.LgetAncestorseg:
    cmpl $-1, %ecx
    je .LgetAncestorsdfs
    leaq to92(%rip), %r9
    movslq %ecx, %rax
    movl (%r9,%rax,4), %r10d  # v
    leaq vis92(%rip), %r9
    movslq %r10d, %rax
    cmpl $0, (%r9,%rax,4)
    jne .LgetAncestorsegn
    movl $1, (%r9,%rax,4)
    # anc[v] 置位 u
    movl %r14d, %eax
    shrl $6, %eax  # 字号
    movl %r14d, %edi
    andl $63, %edi
    movq $1, %rsi
    movq %rcx, %r11
    movq %rdi, %rcx
    shlq %cl, %rsi
    movq %r11, %rcx
    movl %r10d, %edx
    shll $4, %edx
    addl %eax, %edx
    movslq %edx, %rdx
    leaq anc92(%rip), %rdi
    orq %rsi, (%rdi,%rdx,8)
    # 入栈
    leaq stk92(%rip), %r9
    movslq %r15d, %rax
    movl %r10d, (%r9,%rax,4)
    incl %r15d
.LgetAncestorsegn:
    leaq nxt92(%rip), %r9
    movslq %ecx, %rax
    movl (%r9,%rax,4), %ecx
    jmp .LgetAncestorseg
.LgetAncestorsdfsd:
    incl %r14d
    jmp .LgetAncestorsu
.LgetAncestorsud:
    # 输出（按位号升序）
    xorl %r14d, %r14d  # i
    xorl %r13d, %r13d  # 池游标
.LgetAncestorsoi:
    cmpl %r12d, %r14d
    jge .LgetAncestorsoid
    leaq rowp92(%rip), %r8
    movslq %r13d, %rax
    leaq pool92(%rip), %rdx
    leaq (%rdx,%rax,4), %rdx
    movslq %r14d, %rax
    movq %rdx, (%r8,%rax,8)
    xorl %r15d, %r15d  # 个数
    xorl %r10d, %r10d  # 位号
.LgetAncestorsobit:
    cmpl $1000, %r10d
    jge .LgetAncestorsobd
    movl %r14d, %eax
    shll $4, %eax
    movl %r10d, %edi
    shrl $6, %edi
    addl %edi, %eax
    movslq %eax, %rax
    leaq anc92(%rip), %r9
    movq (%r9,%rax,8), %rsi
    movl %r10d, %ecx
    andl $63, %ecx
    btq %rcx, %rsi
    jnc .LgetAncestorsobn
    movslq %r13d, %rdx
    leaq pool92(%rip), %r8
    movl %r10d, (%r8,%rdx,4)
    incl %r13d
    incl %r15d
.LgetAncestorsobn:
    incl %r10d
    jmp .LgetAncestorsobit
.LgetAncestorsobd:
    leaq cols92(%rip), %r8
    movslq %r14d, %rax
    movl %r15d, (%r8,%rax,4)
    incl %r14d
    jmp .LgetAncestorsoi
.LgetAncestorsoid:
    leaq rowp92(%rip), %rax
    leaq cols92(%rip), %rcx
    movq %rcx, (%rbp)
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

