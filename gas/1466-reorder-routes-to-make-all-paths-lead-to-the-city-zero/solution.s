# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1466. Reorder Routes to Make All Paths Lead to the City Zero
    # int minReorder(int n, int** connections, int connectionsSize, int* connectionsColSize)
    #
    # 建双向邻接表并标记每条弧是否为原始方向，从 0 出发 BFS，
    # 凡是"从父节点指向子节点"的原始弧都需要反向。
    .bss
head66:
    .zero 50005 * 4
to66:
    .zero 100005 * 4
nxt66:
    .zero 100005 * 4
flg66:
    .zero 100005 * 4
q66:
    .zero 50005 * 4
vis66:
    .zero 50005 * 1
    .text
    .globl minReorder
minReorder:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movl %edi, (%rsp)  # n
    movq %rsi, 8(%rsp)  # connections
    movl %edx, 16(%rsp)  # connectionsSize
    leaq head66(%rip), %rbx
    leaq to66(%rip), %r12
    leaq nxt66(%rip), %r13
    leaq flg66(%rip), %r14
    xorl %ecx, %ecx
.LminReorderih:
    cmpl %edi, %ecx
    jge .LminReorderihd
    movslq %ecx, %rax
    movl $-1, (%rbx,%rax,4)
    incl %ecx
    jmp .LminReorderih
.LminReorderihd:
    xorl %ecx, %ecx
.LminReorderec:
    cmpl 16(%rsp), %ecx
    jge .LminReorderecd
    movq 8(%rsp), %rsi
    movslq %ecx, %rax
    movq (%rsi,%rax,8), %rsi
    movl (%rsi), %eax  # u
    movl 4(%rsi), %edx  # v
    movl %ecx, %r8d
    addl %r8d, %r8d  # 2i
    # 弧 u -> v（原始方向）
    movslq %r8d, %r9
    movl %edx, (%r12,%r9,4)
    movl $1, (%r14,%r9,4)
    movslq %eax, %rax
    movl (%rbx,%rax,4), %r10d
    movl %r10d, (%r13,%r9,4)
    movl %r8d, (%rbx,%rax,4)
    # 弧 v -> u（反向）
    incl %r8d
    movslq %r8d, %r9
    movl (%rsi), %eax
    movl %eax, (%r12,%r9,4)
    movl $0, (%r14,%r9,4)
    movslq %edx, %rdx
    movl (%rbx,%rdx,4), %r10d
    movl %r10d, (%r13,%r9,4)
    movl %r8d, (%rbx,%rdx,4)
    incl %ecx
    jmp .LminReorderec
.LminReorderecd:
    leaq q66(%rip), %r15
    leaq vis66(%rip), %rdi
    xorl %eax, %eax
    movl (%rsp), %ecx  # n
.LminReorderzv:
    testl %ecx, %ecx
    js .LminReorderzvd
    movslq %ecx, %rdx
    movb $0, (%rdi,%rdx,1)
    decl %ecx
    jmp .LminReorderzv
.LminReorderzvd:
    movb $1, (%rdi)
    movl $0, (%r15)
    movl $1, 24(%rsp)  # qtail
    movl $0, 28(%rsp)  # qhead
    movl $0, 32(%rsp)  # ans
.LminReorderbf:
    movl 28(%rsp), %eax
    cmpl 24(%rsp), %eax
    jge .LminReorderbfd
    movslq %eax, %rax
    movl (%r15,%rax,4), %r8d  # u
    incl 28(%rsp)
    movslq %r8d, %rax
    movl (%rbx,%rax,4), %r9d  # e
.LminReorderel:
    cmpl $-1, %r9d
    je .LminReorderbf
    movslq %r9d, %rax
    movl (%r12,%rax,4), %r10d  # v
    movslq %r10d, %rdx
    cmpb $0, (%rdi,%rdx,1)
    jne .LminReorderen
    movb $1, (%rdi,%rdx,1)
    movl (%r14,%rax,4), %eax
    addl %eax, 32(%rsp)
    movl 24(%rsp), %eax
    movslq %eax, %rcx
    movl %r10d, (%r15,%rcx,4)
    incl 24(%rsp)
.LminReorderen:
    movslq %r9d, %rax
    movl (%r13,%rax,4), %r9d
    jmp .LminReorderel
.LminReorderbfd:
    movl 32(%rsp), %eax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

