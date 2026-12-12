# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3243. Shortest Distance After Road Addition Queries I
    # int *shortestDistanceAfterQueries(int n, int **queries, int queriesSize,
    #                                   int *queriesColSize, int *returnSize)
    # 初始有链 0->1->...->n-1。每加入一条有向边后做一次 BFS，
    # 结果存入静态数组返回。
    #
    # System V AMD64 ABI: edi = n, rsi = queries, edx = queriesSize,
    #                     rcx = queriesColSize, r8 = returnSize
    .bss
    .balign 4
b_head:
    .zero 1005 * 4
b_to:
    .zero 1005 * 4
b_next:
    .zero 1005 * 4
b_dist:
    .zero 1005 * 4
b_queue:
    .zero 1005 * 4
b_res:
    .zero 1005 * 4
    .text
    .globl shortestDistanceAfterQueries
shortestDistanceAfterQueries:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    movq %rsi, %r13  # queries
    movl %edx, %r14d  # queriesSize
    movq %r8, %r15  # returnSize
    # head[] = -1
    leaq b_head(%rip), %rdi
    xorl %ecx, %ecx
.LshortestDistanceAfterQueriesinit_head:
    cmpl %r12d, %ecx
    jge .LshortestDistanceAfterQuerieshead_done
    movl $-1, (%rdi,%rcx,4)
    incl %ecx
    jmp .LshortestDistanceAfterQueriesinit_head
.LshortestDistanceAfterQuerieshead_done:
    # 初始链边 i -> i+1
    xorl %ebx, %ebx  # edge count
    xorl %ecx, %ecx  # i
.LshortestDistanceAfterQueriesbase_edges:
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %ecx
    jge .LshortestDistanceAfterQueriesbase_done
    movl %ecx, %edx
    incl %edx  # i + 1
    leaq b_to(%rip), %rdi
    movl %edx, (%rdi,%rbx,4)
    leaq b_next(%rip), %rdi
    leaq b_head(%rip), %r8
    movl (%r8,%rcx,4), %edx
    movl %edx, (%rdi,%rbx,4)
    movl %ebx, (%r8,%rcx,4)
    incl %ebx
    incl %ecx
    jmp .LshortestDistanceAfterQueriesbase_edges
.LshortestDistanceAfterQueriesbase_done:
    xorl %ebp, %ebp  # query index
.LshortestDistanceAfterQueriesquery_loop:
    cmpl %r14d, %ebp
    jge .LshortestDistanceAfterQueriesdone
    # 加入当前查询边 u -> v
    movq (%r13,%rbp,8), %rax
    movl (%rax), %r9d  # u
    movl 4(%rax), %r10d  # v
    leaq b_to(%rip), %rdi
    movl %r10d, (%rdi,%rbx,4)
    leaq b_next(%rip), %rdi
    leaq b_head(%rip), %r8
    movl (%r8,%r9,4), %edx
    movl %edx, (%rdi,%rbx,4)
    movl %ebx, (%r8,%r9,4)
    incl %ebx
    # BFS
    leaq b_dist(%rip), %r10
    xorl %ecx, %ecx
.LshortestDistanceAfterQueriesclear_dist:
    cmpl %r12d, %ecx
    jge .LshortestDistanceAfterQueriesdist_done
    movl $-1, (%r10,%rcx,4)
    incl %ecx
    jmp .LshortestDistanceAfterQueriesclear_dist
.LshortestDistanceAfterQueriesdist_done:
    movl $0, (%r10)
    leaq b_queue(%rip), %r11
    movl $0, (%r11)
    xorl %ecx, %ecx  # queue head
    movl $1, %edx  # queue tail
.LshortestDistanceAfterQueriesbfs:
    cmpl %edx, %ecx
    jge .LshortestDistanceAfterQueriesbfs_done
    movl (%r11,%rcx,4), %eax
    incl %ecx
    movl %r12d, %r9d
    decl %r9d
    cmpl %r9d, %eax
    je .LshortestDistanceAfterQueriesbfs_done
    leaq b_head(%rip), %rdi
    movl (%rdi,%rax,4), %esi
.LshortestDistanceAfterQueriesedge_loop:
    cmpl $-1, %esi
    je .LshortestDistanceAfterQueriesbfs
    leaq b_to(%rip), %rdi
    movl (%rdi,%rsi,4), %r8d  # y
    cmpl $-1, (%r10,%r8,4)
    jne .LshortestDistanceAfterQueriesedge_next
    movl (%r10,%rax,4), %r9d
    incl %r9d
    movl %r9d, (%r10,%r8,4)
    movl %r8d, (%r11,%rdx,4)
    incl %edx
.LshortestDistanceAfterQueriesedge_next:
    leaq b_next(%rip), %rdi
    movl (%rdi,%rsi,4), %esi
    jmp .LshortestDistanceAfterQueriesedge_loop
.LshortestDistanceAfterQueriesbfs_done:
    movl %r12d, %eax
    decl %eax
    movl (%r10,%rax,4), %eax
    leaq b_res(%rip), %rdi
    movl %eax, (%rdi,%rbp,4)
    incl %ebp
    jmp .LshortestDistanceAfterQueriesquery_loop
.LshortestDistanceAfterQueriesdone:
    movl %r14d, (%r15)
    leaq b_res(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

