# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3319. K-th Largest Perfect Subtree Size in Binary Tree
    # int kthLargestPerfectSubtree(struct TreeNode *root, int k)
    # 后序遍历：若左右子树都是完美二叉树且大小相等，则当前子树完美。
    # 收集所有完美子树大小，降序排序后取第 k 大。
    #
    # struct TreeNode 布局：val @0, left @8, right @16
    #
    # System V AMD64 ABI: rdi = root, esi = k
    .bss
    .balign 4
t3319_sizes:
    .zero 2005 * 4
t3319_count:
    .zero 1 * 4
    .text
    .globl kthLargestPerfectSubtree
kthLargestPerfectSubtree:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movq %rdi, %r12  # root
    movl %esi, %r13d  # k
    movl $0, t3319_count(%rip)
    movq %r12, %rdi
    call t3319_dfs  # 收集完美子树大小
    leaq t3319_sizes(%rip), %rdi
    movl t3319_count(%rip), %esi
    call t3319_sort_desc
    movl $-1, %eax
    movl t3319_count(%rip), %ecx
    cmpl %ecx, %r13d
    jg .LkthLargestPerfectSubtreeret
    leaq t3319_sizes(%rip), %r8
    movl %r13d, %ecx
    decl %ecx
    movl (%r8,%rcx,4), %eax
.LkthLargestPerfectSubtreeret:
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---------------------------------------------------------------
    # t3319_dfs: 返回完美子树大小，不完美返回 -1；同时记录到 sizes
    #   rdi = 结点
    # ---------------------------------------------------------------
t3319_dfs:
    testq %rdi, %rdi
    jz .Lt3319_dfsnull
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    cmpq $0, 8(%rbx)
    jne .Lt3319_dfsrec
    cmpq $0, 16(%rbx)
    jne .Lt3319_dfsrec
    movl $1, %eax  # 叶子
    jmp .Lt3319_dfsrecord
.Lt3319_dfsrec:
    movq 8(%rbx), %rdi
    call t3319_dfs
    movl %eax, %r12d  # 左子树大小
    movq 16(%rbx), %rdi
    call t3319_dfs
    cmpl $-1, %r12d
    je .Lt3319_dfsnot
    cmpl $-1, %eax
    je .Lt3319_dfsnot
    cmpl %r12d, %eax
    jne .Lt3319_dfsnot
    leal 1(,%r12,2), %eax
.Lt3319_dfsrecord:
    movl t3319_count(%rip), %ecx
    leaq t3319_sizes(%rip), %rdx
    movl %eax, (%rdx,%rcx,4)
    incl %ecx
    movl %ecx, t3319_count(%rip)
    jmp .Lt3319_dfsout
.Lt3319_dfsnot:
    movl $-1, %eax
.Lt3319_dfsout:
    popq %r12
    popq %rbx
    ret
.Lt3319_dfsnull:
    movl $-1, %eax
    ret
    # ---------------------------------------------------------------
    # t3319_sort_desc: 插入排序（降序）
    #   rdi = 数组, esi = 长度
    # ---------------------------------------------------------------
t3319_sort_desc:
    movl $1, %ecx
.Lt3319_sort_descouter:
    cmpl %esi, %ecx
    jge .Lt3319_sort_descdone
    movl (%rdi,%rcx,4), %eax
    movl %ecx, %edx
.Lt3319_sort_descinner:
    testl %edx, %edx
    jz .Lt3319_sort_descplace
    movl -4(%rdi,%rdx,4), %r8d
    cmpl %eax, %r8d
    jge .Lt3319_sort_descplace
    movl %r8d, (%rdi,%rdx,4)
    decl %edx
    jmp .Lt3319_sort_descinner
.Lt3319_sort_descplace:
    movl %eax, (%rdi,%rdx,4)
    incl %ecx
    jmp .Lt3319_sort_descouter
.Lt3319_sort_descdone:
    ret
    .section .note.GNU-stack,"",@progbits

