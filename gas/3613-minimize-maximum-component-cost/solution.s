# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3613. Minimize Maximum Component Cost
    # int minCost(int n, int **edges, int edgesSize, int *edgesColSize, int k)
    # 按边权从小到大加入并查集：当连通分量数 <= k 时，当前边的权重就是答案。
    # 因为所有更小的边都已尽量加入，而剩余更大的边可以全部删除。
    #
    # System V AMD64 ABI: rdi = n, rsi = edges, edx = edgesSize,
    #                     rcx = edgesColSize, r8d = k
    .bss
    .balign 8
ord:
    .zero 100005 * 4
parent:
    .zero 50005 * 4
rank:
    .zero 50005 * 4
    .text
    # 以边权为关键字的下沉操作
    # rdi = ord, rdx = edges, esi = root, ecx = size
sift_idx:
    movl %esi, %r8d
.Lsift_idxloop:
    leal 1(%r8,%r8,1), %r9d
    cmpl %ecx, %r9d
    jge .Lsift_idxdone
    movl %r9d, %r10d
    incl %r10d
    cmpl %ecx, %r10d
    jge .Lsift_idxcmp
    movl (%rdi,%r9,4), %eax
    movq (%rdx,%rax,8), %rax
    movl 8(%rax), %esi
    movl (%rdi,%r10,4), %eax
    movq (%rdx,%rax,8), %rax
    movl 8(%rax), %r11d
    cmpl %r11d, %esi
    jge .Lsift_idxcmp
    movl %r10d, %r9d
.Lsift_idxcmp:
    movl (%rdi,%r9,4), %eax
    movq (%rdx,%rax,8), %rax
    movl 8(%rax), %esi
    movl (%rdi,%r8,4), %eax
    movq (%rdx,%rax,8), %rax
    movl 8(%rax), %r11d
    cmpl %esi, %r11d
    jge .Lsift_idxdone
    movl (%rdi,%r8,4), %eax
    movl (%rdi,%r9,4), %r10d
    movl %r10d, (%rdi,%r8,4)
    movl %eax, (%rdi,%r9,4)
    movl %r9d, %r8d
    jmp .Lsift_idxloop
.Lsift_idxdone:
    ret
    # edi = 结点，返回 eax = 根
dsu_find:
    movl %edi, %eax
.Ldsu_findf:
    movl (%rbx,%rax,4), %edx
    cmpl %eax, %edx
    je .Ldsu_finddone
    movl %edx, %eax
    jmp .Ldsu_findf
.Ldsu_finddone:
    ret
    .globl minCost
minCost:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movl %edi, %r12d  # n
    movq %rsi, %r13  # edges
    movl %edx, %r14d  # m
    movl %r8d, (%rsp)  # k
    leaq ord(%rip), %rbp
    leaq parent(%rip), %rbx
    cmpl %r12d, %r8d
    jl .LminCostrun
    xorl %eax, %eax
    jmp .LminCostret
.LminCostrun:
    # ord[i] = i
    xorl %ecx, %ecx
.LminCostord_init:
    cmpl %r14d, %ecx
    jge .LminCostord_done
    movl %ecx, (%rbp,%rcx,4)
    incl %ecx
    jmp .LminCostord_init
.LminCostord_done:
    # 堆排序（升序）
    movl %r14d, %r15d
    shrl $1, %r15d
    decl %r15d
.LminCostbuild:
    testl %r15d, %r15d
    js .LminCostextract_prep
    movl %r15d, %esi
    movl %r14d, %ecx
    movq %rbp, %rdi
    movq %r13, %rdx
    call sift_idx
    decl %r15d
    jmp .LminCostbuild
.LminCostextract_prep:
    movl %r14d, %r15d
    decl %r15d
.LminCostextract:
    testl %r15d, %r15d
    jle .LminCostsorted
    movl (%rbp), %eax
    movl (%rbp,%r15,4), %ecx
    movl %ecx, (%rbp)
    movl %eax, (%rbp,%r15,4)
    xorl %esi, %esi
    movl %r15d, %ecx
    movq %rbp, %rdi
    movq %r13, %rdx
    call sift_idx
    decl %r15d
    jmp .LminCostextract
.LminCostsorted:
    movl (%rsp), %r15d  # k
    # 并查集初始化
    xorl %ecx, %ecx
.LminCostinit:
    cmpl %r12d, %ecx
    jge .LminCostinit_done
    movl %ecx, (%rbx,%rcx,4)
    leaq rank(%rip), %rax
    movl $0, (%rax,%rcx,4)
    incl %ecx
    jmp .LminCostinit
.LminCostinit_done:
    movl %r12d, %eax
    movl %eax, 8(%rsp)  # 连通分量数
    xorl %r8d, %r8d  # 排序后位置
.LminCostedge_loop:
    cmpl %r14d, %r8d
    jge .LminCostno_answer
    movl (%rbp,%r8,4), %eax
    movq (%r13,%rax,8), %rax
    movl (%rax), %r9d  # u
    movl 4(%rax), %r10d  # v
    movl 8(%rax), %r11d  # w
    movl %r9d, %edi
    call dsu_find
    movl %eax, %r9d
    movl %r10d, %edi
    call dsu_find
    movl %eax, %r10d
    cmpl %r10d, %r9d
    je .LminCostnext_edge
    leaq rank(%rip), %rax
    movl (%rax,%r9,4), %edx
    cmpl (%rax,%r10,4), %edx
    jge .LminCostno_swap
    xchgl %r10d, %r9d
.LminCostno_swap:
    movl %r9d, (%rbx,%r10,4)
    leaq rank(%rip), %rax
    movl (%rax,%r9,4), %edx
    cmpl (%rax,%r10,4), %edx
    jne .LminCostmerged
    incl %edx
    movl %edx, (%rax,%r9,4)
.LminCostmerged:
    movl 8(%rsp), %eax
    decl %eax
    movl %eax, 8(%rsp)
    cmpl %r15d, %eax
    jle .LminCostanswer
.LminCostnext_edge:
    incl %r8d
    jmp .LminCostedge_loop
.LminCostanswer:
    movl %r11d, %eax
    jmp .LminCostret
.LminCostno_answer:
    xorl %eax, %eax
.LminCostret:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

