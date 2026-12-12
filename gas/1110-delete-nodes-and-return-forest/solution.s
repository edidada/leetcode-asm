# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1110. Delete Nodes And Return Forest
    # struct TreeNode** delNodes(struct TreeNode* root, int* to_delete, int to_deleteSize, int* returnSize)
    #
    # 后序 dfs(node, isRoot)：节点被删时两个孩子各自成为新森林的根（isRoot=1），返回空；
    # 否则递归处理孩子，自己若是根就记进答案。
    .bss
    .balign 4
dn_mark:
    .zero 1005 * 1
dn_out:
    .zero 1005 * 8
dn_cnt:
    .zero 1 * 4
    .text
    .globl delNodes
delNodes:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %r12
    movq %rsi, %r13
    movl %edx, %r14d
    movq %rcx, %r15
    leaq dn_mark(%rip), %rdi
    xorl %eax, %eax
    movl $1005, %ecx
    rep stosb
    movl $0, dn_cnt(%rip)
    leaq dn_mark(%rip), %r8
    xorl %ecx, %ecx
.LdelNodesm:
    cmpl %r14d, %ecx
    jge .LdelNodesmd
    movslq %ecx, %rax
    movl (%r13,%rax,4), %edx
    movslq %edx, %rdx
    movb $1, (%r8,%rdx,1)
    incl %ecx
    jmp .LdelNodesm
.LdelNodesmd:
    movq %r12, %rdi
    movl $1, %esi
    call dn_dfs
    movl dn_cnt(%rip), %ecx
    movl %ecx, (%r15)
    movslq %ecx, %rdi
    shlq $3, %rdi
    call malloc@PLT
    movq %rax, %rbx
    leaq dn_out(%rip), %rsi
    movl dn_cnt(%rip), %ecx
    xorl %edx, %edx
.LdelNodescp:
    cmpl %ecx, %edx
    jge .LdelNodescpd
    movslq %edx, %rax
    movq (%rsi,%rax,8), %r8
    movq %r8, (%rbx,%rax,8)
    incl %edx
    jmp .LdelNodescp
.LdelNodescpd:
    movq %rbx, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # struct TreeNode* dn_dfs(struct TreeNode* node, int isRoot)
dn_dfs:
    pushq %rbx
    pushq %r12
    pushq %r13
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    xorl %r13d, %r13d
    testq %rbx, %rbx
    jnz .Ldn_dfsnz
    jmp .Ldn_dfsend
.Ldn_dfsnz:
    leaq dn_mark(%rip), %rax
    movslq (%rbx), %rcx
    cmpb $0, (%rax,%rcx,1)
    je .Ldn_dfskeep
    movq 8(%rbx), %rdi
    movl $1, %esi
    call dn_dfs
    movq 16(%rbx), %rdi
    movl $1, %esi
    call dn_dfs
    xorl %r13d, %r13d
    jmp .Ldn_dfsend
.Ldn_dfskeep:
    movq 8(%rbx), %rdi
    xorl %esi, %esi
    call dn_dfs
    movq %rax, 8(%rbx)
    movq 16(%rbx), %rdi
    xorl %esi, %esi
    call dn_dfs
    movq %rax, 16(%rbx)
    testl %r12d, %r12d
    jz .Ldn_dfsnoroot
    leaq dn_out(%rip), %rax
    movl dn_cnt(%rip), %ecx
    movslq %ecx, %rcx
    movq %rbx, (%rax,%rcx,8)
    incl dn_cnt(%rip)
.Ldn_dfsnoroot:
    movq %rbx, %r13
.Ldn_dfsend:
    movq %r13, %rax
    addq $8, %rsp
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

