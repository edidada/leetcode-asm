# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 988. Smallest String Starting From Leaf
    # char* smallestFromLeaf(struct TreeNode* root)
    #
    # TreeNode: val(0..3) | left(8) | right(16)
    # 从根往下 DFS，路径字符存在 path 里；到叶子时把路径逆序写入 tmp 与当前最优串比较。
    .bss
    .balign 8
path:
    .zero 8700 * 1
tmp:
    .zero 8700 * 1
best:
    .zero 8700 * 1
blen:
    .zero 1 * 4
    .text
    .globl smallestFromLeaf
smallestFromLeaf:
    pushq %rbx
    movl $-1, blen(%rip)
    xorl %esi, %esi
    call dfs
    movslq blen(%rip), %rdi
    incq %rdi
    call malloc@PLT
    movq %rax, %rbx
    movq %rax, %rdi
    leaq best(%rip), %rsi
    movslq blen(%rip), %rcx
    incl %ecx
    rep movsb
    movq %rbx, %rax
    popq %rbx
    ret
    # dfs(rdi=node, esi=depth)
dfs:
    testq %rdi, %rdi
    jz .Ldfsret0
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq path(%rip), %r13
    movslq %r12d, %rax
    movl (%rbx), %edx
    addl $97, %edx
    movb %dl, (%r13,%rax,1)
    movq 8(%rbx), %r8
    movq 16(%rbx), %rbp
    movq %r8, %rax
    orq %rbp, %rax
    jnz .Ldfsinner
    movl %r12d, %ecx
    incl %ecx
    leaq path(%rip), %rsi
    leaq tmp(%rip), %rdi
    xorl %edx, %edx
.Ldfsrev:
    cmpl %ecx, %edx
    jge .Ldfsrevd
    movl %ecx, %eax
    decl %eax
    subl %edx, %eax
    movslq %eax, %rax
    movb (%rsi,%rax,1), %r10b
    movslq %edx, %rax
    movb %r10b, (%rdi,%rax,1)
    incl %edx
    jmp .Ldfsrev
.Ldfsrevd:
    movslq %ecx, %rax
    movb $0, (%rdi,%rax,1)
    movl blen(%rip), %eax
    cmpl $-1, %eax
    je .Ldfstake
    cmpl %eax, %ecx
    jl .Ldfstake
    jg .Ldfsfin
    leaq tmp(%rip), %rsi
    leaq best(%rip), %rdi
    xorl %edx, %edx
.Ldfscmp:
    cmpl %ecx, %edx
    jge .Ldfsfin
    movslq %edx, %rax
    movb (%rsi,%rax,1), %r10b
    movb (%rdi,%rax,1), %r11b
    cmpb %r11b, %r10b
    jb .Ldfstake
    ja .Ldfsfin
    incl %edx
    jmp .Ldfscmp
.Ldfstake:
    movl %ecx, blen(%rip)
    leaq tmp(%rip), %rsi
    leaq best(%rip), %rdi
    movslq %ecx, %rcx
    incq %rcx
    rep movsb
    jmp .Ldfsfin
.Ldfsinner:
    movq %r8, %rdi
    movl %r12d, %esi
    incl %esi
    call dfs
    movq %rbp, %rdi
    movl %r12d, %esi
    incl %esi
    call dfs
.Ldfsfin:
    addq $8, %rsp
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
.Ldfsret0:
    ret
    .section .note.GNU-stack,"",@progbits

