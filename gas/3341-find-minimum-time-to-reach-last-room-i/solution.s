# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3341. Find Minimum Time to Reach Last Room I
    # int minTimeToReach(int **moveTime, int moveTimeSize, int *moveTimeColSize)
    # 网格最短路：到达相邻房间固定花费 1 秒，且进入时间不能早于 moveTime。
    # 用 O(V²) 的 Dijkstra（V <= 2500）。
    #
    # System V AMD64 ABI: rdi = moveTime, esi = 行数, rdx = 列数数组
    .bss
    .balign 8
d1_dist:
    .zero 2505 * 8
d1_vis:
    .zero 2505 * 1
    .text
    .globl minTimeToReach
minTimeToReach:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %r15  # moveTime
    movl %esi, %r12d  # n
    movl (%rdx), %r13d  # m
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, %r14d  # total
    leaq d1_dist(%rip), %rbx
    leaq d1_vis(%rip), %rbp
    # 清空访问标记
    movq %rbp, %rdi
    xorl %eax, %eax
    movl %r14d, %ecx
    rep stosb
    # dist 初始化为无穷大
    movq %rbx, %rdi
    movq $9223372036854775807, %rax
    movl %r14d, %ecx
    rep stosq
    movq $0, (%rbx)
    movl %r14d, %r9d  # 最多迭代 V 次
.LminTimeToReachouter:
    testl %r9d, %r9d
    jle .LminTimeToReachfinish
    # 找未访问且 dist 最小的结点
    movq $9223372036854775807, %rax
    movl $-1, %r10d
    xorl %ecx, %ecx
.LminTimeToReachfind:
    cmpl %r14d, %ecx
    jge .LminTimeToReachfind_done
    cmpb $0, (%rbp,%rcx,1)
    jne .LminTimeToReachfind_next
    movq (%rbx,%rcx,8), %rdx
    cmpq %rax, %rdx
    jae .LminTimeToReachfind_next
    movq %rdx, %rax
    movl %ecx, %r10d
.LminTimeToReachfind_next:
    incl %ecx
    jmp .LminTimeToReachfind
.LminTimeToReachfind_done:
    cmpl $-1, %r10d
    je .LminTimeToReachfinish
    movl %r14d, %eax
    decl %eax
    cmpl %eax, %r10d
    je .LminTimeToReachfinish
    movb $1, (%rbp,%r10,1)
    # r = u / m, c = u % m
    movl %r10d, %eax
    xorl %edx, %edx
    divl %r13d
    movl %eax, (%rsp)  # r
    movl %edx, 4(%rsp)  # c
    movq (%rbx,%r10,8), %r11
    movq %r11, 8(%rsp)  # dist[u]
    movl (%rsp), %eax  # r
    addl $-1, %eax
    js .LminTimeToReachmacro_RELAX1_1skip
    cmpl %r12d, %eax
    jge .LminTimeToReachmacro_RELAX1_1skip
    movl 4(%rsp), %ecx  # c
    addl $0, %ecx
    js .LminTimeToReachmacro_RELAX1_1skip
    cmpl %r13d, %ecx
    jge .LminTimeToReachmacro_RELAX1_1skip
    imull %r13d, %eax
    addl %ecx, %eax  # v = nr * m + nc
    movl (%rsp), %edx
    addl $-1, %edx
    movq (%r15,%rdx,8), %rdx
    movl (%rdx,%rcx,4), %edx  # moveTime[nr][nc]
    movq 8(%rsp), %r8  # dist[u]
    cmpq %rdx, %r8
    cmovlq %rdx, %r8  # max(dist[u], moveTime[v])
    incq %r8  # + 1 秒
    movq (%rbx,%rax,8), %r11
    cmpq %r11, %r8
    jge .LminTimeToReachmacro_RELAX1_1skip
    movq %r8, (%rbx,%rax,8)
.LminTimeToReachmacro_RELAX1_1skip:
    movl (%rsp), %eax  # r
    addl $1, %eax
    js .LminTimeToReachmacro_RELAX1_2skip
    cmpl %r12d, %eax
    jge .LminTimeToReachmacro_RELAX1_2skip
    movl 4(%rsp), %ecx  # c
    addl $0, %ecx
    js .LminTimeToReachmacro_RELAX1_2skip
    cmpl %r13d, %ecx
    jge .LminTimeToReachmacro_RELAX1_2skip
    imull %r13d, %eax
    addl %ecx, %eax  # v = nr * m + nc
    movl (%rsp), %edx
    addl $1, %edx
    movq (%r15,%rdx,8), %rdx
    movl (%rdx,%rcx,4), %edx  # moveTime[nr][nc]
    movq 8(%rsp), %r8  # dist[u]
    cmpq %rdx, %r8
    cmovlq %rdx, %r8  # max(dist[u], moveTime[v])
    incq %r8  # + 1 秒
    movq (%rbx,%rax,8), %r11
    cmpq %r11, %r8
    jge .LminTimeToReachmacro_RELAX1_2skip
    movq %r8, (%rbx,%rax,8)
.LminTimeToReachmacro_RELAX1_2skip:
    movl (%rsp), %eax  # r
    addl $0, %eax
    js .LminTimeToReachmacro_RELAX1_3skip
    cmpl %r12d, %eax
    jge .LminTimeToReachmacro_RELAX1_3skip
    movl 4(%rsp), %ecx  # c
    addl $-1, %ecx
    js .LminTimeToReachmacro_RELAX1_3skip
    cmpl %r13d, %ecx
    jge .LminTimeToReachmacro_RELAX1_3skip
    imull %r13d, %eax
    addl %ecx, %eax  # v = nr * m + nc
    movl (%rsp), %edx
    addl $0, %edx
    movq (%r15,%rdx,8), %rdx
    movl (%rdx,%rcx,4), %edx  # moveTime[nr][nc]
    movq 8(%rsp), %r8  # dist[u]
    cmpq %rdx, %r8
    cmovlq %rdx, %r8  # max(dist[u], moveTime[v])
    incq %r8  # + 1 秒
    movq (%rbx,%rax,8), %r11
    cmpq %r11, %r8
    jge .LminTimeToReachmacro_RELAX1_3skip
    movq %r8, (%rbx,%rax,8)
.LminTimeToReachmacro_RELAX1_3skip:
    movl (%rsp), %eax  # r
    addl $0, %eax
    js .LminTimeToReachmacro_RELAX1_4skip
    cmpl %r12d, %eax
    jge .LminTimeToReachmacro_RELAX1_4skip
    movl 4(%rsp), %ecx  # c
    addl $1, %ecx
    js .LminTimeToReachmacro_RELAX1_4skip
    cmpl %r13d, %ecx
    jge .LminTimeToReachmacro_RELAX1_4skip
    imull %r13d, %eax
    addl %ecx, %eax  # v = nr * m + nc
    movl (%rsp), %edx
    addl $0, %edx
    movq (%r15,%rdx,8), %rdx
    movl (%rdx,%rcx,4), %edx  # moveTime[nr][nc]
    movq 8(%rsp), %r8  # dist[u]
    cmpq %rdx, %r8
    cmovlq %rdx, %r8  # max(dist[u], moveTime[v])
    incq %r8  # + 1 秒
    movq (%rbx,%rax,8), %r11
    cmpq %r11, %r8
    jge .LminTimeToReachmacro_RELAX1_4skip
    movq %r8, (%rbx,%rax,8)
.LminTimeToReachmacro_RELAX1_4skip:
    decl %r9d
    jmp .LminTimeToReachouter
.LminTimeToReachfinish:
    movl %r14d, %ecx
    decl %ecx
    movq (%rbx,%rcx,8), %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

