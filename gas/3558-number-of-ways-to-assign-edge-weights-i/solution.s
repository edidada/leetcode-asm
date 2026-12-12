# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3558. Number of Ways to Assign Edge Weights I
    # int assignEdgeWeights(int **edges, int edgesSize, int *edgesColSize)
    # 树以 1 为根，设最大深度为 d（边数）。每条边权只能取 1 或 2，
    # d 条边总权为奇数的方案数是 2^(d-1)（d >= 1）。
    # 先用邻接表 + BFS 求出最大深度，再快速幂取模。
    #
    # System V AMD64 ABI: rdi = edges, esi = edgesSize, rdx = edgesColSize
    .bss
    .balign 4
ae_head:
    .zero 100001 * 4
ae_to:
    .zero 200002 * 4
ae_next:
    .zero 200002 * 4
ae_queue:
    .zero 100001 * 4
ae_depth:
    .zero 100001 * 4
    .text
    .globl assignEdgeWeights
assignEdgeWeights:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d
    incl %r12d  # n = edgesSize + 1
    testl %esi, %esi
    jz .LassignEdgeWeightszero
    movq %rdi, %r13  # edges
    movl %esi, %r14d  # edgesSize
    leaq ae_head(%rip), %r15
    leaq ae_to(%rip), %rbx
    leaq ae_next(%rip), %r11
    xorl %ecx, %ecx
.LassignEdgeWeightsinit_head:
    cmpl %r12d, %ecx
    jg .LassignEdgeWeightsbuild
    movl $-1, (%r15,%rcx,4)
    incl %ecx
    jmp .LassignEdgeWeightsinit_head
.LassignEdgeWeightsbuild:
    xorl %ecx, %ecx
.LassignEdgeWeightsedge:
    cmpl %r14d, %ecx
    jge .LassignEdgeWeightsbfs_init
    movq (%r13,%rcx,8), %rax
    movl (%rax), %edx  # u
    movl 4(%rax), %eax  # v
    leal (%rcx,%rcx,1), %r8d  # 2e
    leal 1(%r8), %r9d  # 2e + 1
    movl %eax, (%rbx,%r8,4)
    movl (%r15,%rdx,4), %r10d
    movl %r10d, (%r11,%r8,4)
    movl %r8d, (%r15,%rdx,4)
    movl %edx, (%rbx,%r9,4)
    movl (%r15,%rax,4), %r10d
    movl %r10d, (%r11,%r9,4)
    movl %r9d, (%r15,%rax,4)
    incl %ecx
    jmp .LassignEdgeWeightsedge
.LassignEdgeWeightsbfs_init:
    leaq ae_to(%rip), %r13
    leaq ae_next(%rip), %r14
    leaq ae_depth(%rip), %rbx
    xorl %ecx, %ecx
.LassignEdgeWeightsinit_depth:
    cmpl %r12d, %ecx
    jg .LassignEdgeWeightsstart
    movl $-1, (%rbx,%rcx,4)
    incl %ecx
    jmp .LassignEdgeWeightsinit_depth
.LassignEdgeWeightsstart:
    leaq ae_queue(%rip), %r11
    movl $1, (%r11)
    movl $0, 4(%rbx)
    xorl %r8d, %r8d  # head
    movl $1, %r9d  # tail
    xorl %r10d, %r10d  # max depth
.LassignEdgeWeightsbfs:
    cmpl %r9d, %r8d
    jge .LassignEdgeWeightspow
    movl (%r11,%r8,4), %ecx
    incl %r8d
    movl (%rbx,%rcx,4), %edx
    incl %edx
    movl (%r15,%rcx,4), %eax
.LassignEdgeWeightsadj:
    cmpl $-1, %eax
    je .LassignEdgeWeightsbfs
    movl (%r13,%rax,4), %esi
    cmpl $-1, (%rbx,%rsi,4)
    jne .LassignEdgeWeightsadj_next
    movl %edx, (%rbx,%rsi,4)
    cmpl %r10d, %edx
    jle .LassignEdgeWeightsno_max
    movl %edx, %r10d
.LassignEdgeWeightsno_max:
    movl %esi, (%r11,%r9,4)
    incl %r9d
.LassignEdgeWeightsadj_next:
    movl (%r14,%rax,4), %eax
    jmp .LassignEdgeWeightsadj
.LassignEdgeWeightspow:
    testl %r10d, %r10d
    jz .LassignEdgeWeightszero
    decl %r10d
    movl $1, %eax
    movl $1000000007, %ecx
.LassignEdgeWeightspow_loop:
    testl %r10d, %r10d
    jz .LassignEdgeWeightsdone
    addl %eax, %eax
    cmpl %ecx, %eax
    jl .LassignEdgeWeightsno_mod
    subl %ecx, %eax
.LassignEdgeWeightsno_mod:
    decl %r10d
    jmp .LassignEdgeWeightspow_loop
.LassignEdgeWeightsdone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.LassignEdgeWeightszero:
    xorl %eax, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

