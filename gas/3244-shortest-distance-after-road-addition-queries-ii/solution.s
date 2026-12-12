# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3244. Shortest Distance After Road Addition Queries II
    # int *shortestDistanceAfterQueries(int n, int **queries, int queriesSize,
    #                                   int *queriesColSize, int *returnSize)
    # 维护 nxt[x]：从 x 出发可跳到的下一个仍“保留”的城市；初始 nxt[x]=x+1。
    # 距离初值为 n-1。查询 u -> v 时，从 nxt[u] 开始把 < v 的中间城市
    # 逐个删除（每个城市只会被删一次），每删一个距离减一。
    #
    # System V AMD64 ABI: edi = n, rsi = queries, edx = queriesSize,
    #                     rcx = queriesColSize, r8 = returnSize
    .bss
    .balign 4
skip_next:
    .zero 100005 * 4
q_res:
    .zero 100005 * 4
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
    leaq skip_next(%rip), %r9
    xorl %ecx, %ecx
.LshortestDistanceAfterQueriesinit:
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %ecx
    jge .LshortestDistanceAfterQueriesinit_done
    leal 1(%rcx), %edx
    movl %edx, (%r9,%rcx,4)
    incl %ecx
    jmp .LshortestDistanceAfterQueriesinit
.LshortestDistanceAfterQueriesinit_done:
    movl %r12d, %ebx
    decl %ebx  # distance = n - 1
    xorl %ebp, %ebp  # query index
.LshortestDistanceAfterQueriesquery:
    cmpl %r14d, %ebp
    jge .LshortestDistanceAfterQueriesdone
    movq (%r13,%rbp,8), %rax
    movl (%rax), %ecx  # u
    movl 4(%rax), %esi  # v
    movl %r12d, %edx
    decl %edx
    cmpl %edx, %ecx
    jge .LshortestDistanceAfterQueriesstore
    movl (%r9,%rcx,4), %r10d
    cmpl $-1, %r10d
    je .LshortestDistanceAfterQueriesstore
    cmpl %esi, %r10d
    jge .LshortestDistanceAfterQueriesstore
    movl %r10d, %r11d  # node = nxt[u]
.LshortestDistanceAfterQueriesremove:
    cmpl %esi, %r11d
    jge .LshortestDistanceAfterQueriesset_u
    movl (%r9,%r11,4), %r10d
    movl $-1, (%r9,%r11,4)
    decl %ebx
    movl %r10d, %r11d
    jmp .LshortestDistanceAfterQueriesremove
.LshortestDistanceAfterQueriesset_u:
    movl %esi, (%r9,%rcx,4)
.LshortestDistanceAfterQueriesstore:
    leaq q_res(%rip), %rdi
    movl %ebx, (%rdi,%rbp,4)
    incl %ebp
    jmp .LshortestDistanceAfterQueriesquery
.LshortestDistanceAfterQueriesdone:
    movl %r14d, (%r15)
    leaq q_res(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

