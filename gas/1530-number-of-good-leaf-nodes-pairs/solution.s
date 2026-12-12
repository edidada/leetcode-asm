# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1530. Number of Good Leaf Nodes Pairs
    # int countPairs(struct TreeNode* root, int distance)
    #
    # 后序 DFS：每个子树返回"到该节点深度 <= distance 的叶子深度列表"，
    # 合并左右列表时统计跨子树的合法点对。
    .bss
ans30:
    .zero 4 * 4
    .text
    .globl countPairs
countPairs:
    pushq %rbx
    movl $0, ans30(%rip)
    leaq bufroot30(%rip), %rdx
    call dfs30
    movl ans30(%rip), %eax
    popq %rbx
    ret
    .bss
bufroot30:
    .zero 16 * 4
    .text
    # rdi = node, esi = distance, rdx = 输出缓冲 -> eax = 个数
dfs30:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $128, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    movq 8(%rbx), %rax
    movq 16(%rbx), %rdx
    orq %rdx, %rax
    jnz .Ldfs30internal
    movl $0, (%r13)
    movl $1, %eax
    jmp .Ldfs30ret
.Ldfs30internal:
    xorl %r14d, %r14d  # A 个数
    xorl %r15d, %r15d  # B 个数
    movq 8(%rbx), %rdi
    testq %rdi, %rdi
    jz .Ldfs30nr
    movl %r12d, %esi
    leaq (%rsp), %rdx
    call dfs30
    movl %eax, %r14d
.Ldfs30nr:
    movq 16(%rbx), %rdi
    testq %rdi, %rdi
    jz .Ldfs30nb
    movl %r12d, %esi
    leaq 64(%rsp), %rdx
    call dfs30
    movl %eax, %r15d
.Ldfs30nb:
    xorl %ecx, %ecx
.Ldfs30pa:
    cmpl %r14d, %ecx
    jge .Ldfs30pad
    movslq %ecx, %rax
    movl (%rsp,%rax,4), %r8d
    xorl %edx, %edx
.Ldfs30pb:
    cmpl %r15d, %edx
    jge .Ldfs30pbn
    movslq %edx, %rax
    movl 64(%rsp,%rax,4), %r9d
    movl %r8d, %eax
    addl %r9d, %eax
    addl $2, %eax
    cmpl %r12d, %eax
    jg .Ldfs30pbn2
    incl ans30(%rip)
.Ldfs30pbn2:
    incl %edx
    jmp .Ldfs30pb
.Ldfs30pbn:
    incl %ecx
    jmp .Ldfs30pa
.Ldfs30pad:
    xorl %r8d, %r8d
    xorl %ecx, %ecx
.Ldfs30ma:
    cmpl %r14d, %ecx
    jge .Ldfs30mad
    movslq %ecx, %rax
    movl (%rsp,%rax,4), %r9d
    incl %r9d
    cmpl %r12d, %r9d
    jg .Ldfs30man
    movslq %r8d, %rax
    movl %r9d, (%r13,%rax,4)
    incl %r8d
.Ldfs30man:
    incl %ecx
    jmp .Ldfs30ma
.Ldfs30mad:
    xorl %ecx, %ecx
.Ldfs30mb:
    cmpl %r15d, %ecx
    jge .Ldfs30mbd
    movslq %ecx, %rax
    movl 64(%rsp,%rax,4), %r9d
    incl %r9d
    cmpl %r12d, %r9d
    jg .Ldfs30mbn
    movslq %r8d, %rax
    movl %r9d, (%r13,%rax,4)
    incl %r8d
.Ldfs30mbn:
    incl %ecx
    jmp .Ldfs30mb
.Ldfs30mbd:
    movl %r8d, %eax
.Ldfs30ret:
    addq $128, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

