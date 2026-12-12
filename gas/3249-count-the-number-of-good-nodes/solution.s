# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3249. Count the Number of Good Nodes
    # int countGoodNodes(int **edges, int edgesSize, int *edgesColSize)
    # 树有 n = edgesSize + 1 个节点。先建邻接表，用迭代 DFS 求先序，
    # 再逆序计算子树大小；若某节点所有孩子的子树大小都相等，它就是好节点。
    #
    # System V AMD64 ABI: rdi = edges, esi = edgesSize
    .bss
    .balign 4
t_head:
    .zero 100005 * 4
t_to:
    .zero 200010 * 4
t_next:
    .zero 200010 * 4
t_parent:
    .zero 100005 * 4
t_size:
    .zero 100005 * 4
t_order:
    .zero 100005 * 4
t_stack:
    .zero 100005 * 4
    .text
    .globl countGoodNodes
countGoodNodes:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # edges
    movl %esi, %r13d  # edgesSize
    movl %r13d, %r14d
    incl %r14d  # n = edgesSize + 1
    # head[] = -1
    leaq t_head(%rip), %rdi
    xorl %ecx, %ecx
.LcountGoodNodesclear_head:
    cmpl %r14d, %ecx
    jge .LcountGoodNodeshead_done
    movl $-1, (%rdi,%rcx,4)
    incl %ecx
    jmp .LcountGoodNodesclear_head
.LcountGoodNodeshead_done:
    # 建双向边
    xorl %ebx, %ebx  # edge count
    xorl %ebp, %ebp  # k
.LcountGoodNodesadd_edges:
    cmpl %r13d, %ebp
    jge .LcountGoodNodesadd_done
    movq (%r12,%rbp,8), %rax
    movl (%rax), %r8d  # u
    movl 4(%rax), %r9d  # v
    leaq t_to(%rip), %rdi
    movl %r9d, (%rdi,%rbx,4)
    leaq t_next(%rip), %rdi
    leaq t_head(%rip), %r10
    movl (%r10,%r8,4), %r11d
    movl %r11d, (%rdi,%rbx,4)
    movl %ebx, (%r10,%r8,4)
    incl %ebx
    leaq t_to(%rip), %rdi
    movl %r8d, (%rdi,%rbx,4)
    leaq t_next(%rip), %rdi
    movl (%r10,%r9,4), %r11d
    movl %r11d, (%rdi,%rbx,4)
    movl %ebx, (%r10,%r9,4)
    incl %ebx
    incl %ebp
    jmp .LcountGoodNodesadd_edges
.LcountGoodNodesadd_done:
    # 迭代 DFS 得到先序
    leaq t_head(%rip), %rdi
    leaq t_to(%rip), %rsi
    leaq t_next(%rip), %rbp
    leaq t_stack(%rip), %r9
    movl $0, (%r9)
    movl $1, %r10d  # stack top
    leaq t_order(%rip), %r11
    xorl %ebx, %ebx  # order count
    leaq t_parent(%rip), %r8
    movl $-1, (%r8)  # parent[0] = -1
.LcountGoodNodesdfs:
    testl %r10d, %r10d
    jz .LcountGoodNodesdfs_done
    decl %r10d
    movl (%r9,%r10,4), %eax
    movl %eax, (%r11,%rbx,4)
    incl %ebx
    movl (%r8,%rax,4), %r15d  # parent[u]
    movl (%rdi,%rax,4), %ecx  # first edge
.LcountGoodNodesneigh:
    cmpl $-1, %ecx
    je .LcountGoodNodesdfs
    movl (%rsi,%rcx,4), %edx  # w
    cmpl %r15d, %edx
    je .LcountGoodNodesskip
    movl %eax, (%r8,%rdx,4)
    movl %edx, (%r9,%r10,4)
    incl %r10d
.LcountGoodNodesskip:
    movl (%rbp,%rcx,4), %ecx
    jmp .LcountGoodNodesneigh
.LcountGoodNodesdfs_done:
    # 逆序计算子树大小并统计好节点
    movl %ebx, %eax
    decl %eax  # order index
    xorl %r15d, %r15d  # good count
    leaq t_parent(%rip), %r12
    leaq t_size(%rip), %rbx
.LcountGoodNodesproc:
    testl %eax, %eax
    js .LcountGoodNodesproc_done
    movl (%r11,%rax,4), %edx  # u
    movl (%rdi,%rdx,4), %ecx  # first edge
    movl $1, %r8d  # total size
    movl $-1, %r9d  # first child size
    movl $1, %r10d  # ok flag
    movl (%r12,%rdx,4), %r14d  # parent[u]
.LcountGoodNodeschild:
    cmpl $-1, %ecx
    je .LcountGoodNodeschild_done
    movl (%rsi,%rcx,4), %r13d  # w
    cmpl %r14d, %r13d
    je .LcountGoodNodeschild_next
    movl (%rbx,%r13,4), %r13d  # size[w]
    addl %r13d, %r8d
    cmpl $-1, %r9d
    jne .LcountGoodNodescmp_first
    movl %r13d, %r9d
    jmp .LcountGoodNodeschild_next
.LcountGoodNodescmp_first:
    cmpl %r13d, %r9d
    je .LcountGoodNodeschild_next
    xorl %r10d, %r10d
.LcountGoodNodeschild_next:
    movl (%rbp,%rcx,4), %ecx
    jmp .LcountGoodNodeschild
.LcountGoodNodeschild_done:
    movl %r8d, (%rbx,%rdx,4)
    testl %r10d, %r10d
    jz .LcountGoodNodesnot_good
    incl %r15d
.LcountGoodNodesnot_good:
    decl %eax
    jmp .LcountGoodNodesproc
.LcountGoodNodesproc_done:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

