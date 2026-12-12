# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3342. Find Minimum Time to Reach Last Room II
    # int minTimeToReach(int **moveTime, int moveTimeSize, int *moveTimeColSize)
    # 与 3341 相同，但第 1、3、5... 次移动耗时 1 秒，第 2、4、6... 次耗时 2 秒。
    # 因为每走一步 (r+c) 的奇偶性就翻转，所以进入格子 (nr,nc) 的耗时只取决于
    # 目标格子的奇偶性：坐标为奇数则 +1，偶数则 +2。用带二叉堆的 Dijkstra。
    #
    # System V AMD64 ABI: rdi = moveTime, esi = 行数, rdx = 列数数组
    .bss
    .balign 8
d2_dist:
    .zero 1000000 * 8
d2_vis:
    .zero 1000000 * 1
d2_heap:
    .zero 4200000 * 4
    .text
    .globl minTimeToReach
minTimeToReach:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %rdi, %r15  # moveTime
    movl %esi, %r12d  # n
    movl (%rdx), %r13d  # m
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, %r14d  # total
    leaq d2_dist(%rip), %rbx
    leaq d2_vis(%rip), %rbp
    # 清空访问标记与 dist
    movq %rbp, %rdi
    xorl %eax, %eax
    movl %r14d, %ecx
    rep stosb
    movq %rbx, %rdi
    movq $9223372036854775807, %rax
    movl %r14d, %ecx
    rep stosq
    movq $0, (%rbx)
    leaq d2_heap(%rip), %rax
    movq %rax, (%rsp)  # heap base
    movl $1, 8(%rsp)  # heap size
    movl $0, (%rax)  # push(0)
.LminTimeToReachmainloop:
    cmpl $0, 8(%rsp)
    jle .LminTimeToReachfinish
    # 弹出堆顶
    movq (%rsp), %rcx
    movl (%rcx), %edx
    movl %edx, 32(%rsp)  # u
    movl 8(%rsp), %eax
    decl %eax  # newsize
    movl (%rcx,%rax,4), %r8d
    movl %r8d, (%rcx)
    movl %eax, 8(%rsp)
    xorl %esi, %esi
.LminTimeToReachsiftdown:
    leal 1(%rsi,%rsi,1), %r9d
    cmpl %eax, %r9d
    jge .LminTimeToReachsift_done
    movl %r9d, %r10d
    leal 1(%r9), %r11d
    cmpl %eax, %r11d
    jge .LminTimeToReachhave_best
    movl (%rcx,%r11,4), %edi
    movl (%rcx,%r9,4), %edx
    movq (%rbx,%rdi,8), %rdi
    movq (%rbx,%rdx,8), %rdx
    cmpq %rdx, %rdi
    jge .LminTimeToReachhave_best
    movl %r11d, %r10d
.LminTimeToReachhave_best:
    movl (%rcx,%r10,4), %edi
    movl (%rcx,%rsi,4), %edx
    movq (%rbx,%rdi,8), %rdi
    movq (%rbx,%rdx,8), %rdx
    cmpq %rdx, %rdi
    jge .LminTimeToReachsift_done
    movl (%rcx,%r10,4), %edx
    movl (%rcx,%rsi,4), %r11d
    movl %r11d, (%rcx,%r10,4)
    movl %edx, (%rcx,%rsi,4)
    movl %r10d, %esi
    jmp .LminTimeToReachsiftdown
.LminTimeToReachsift_done:
    movl 32(%rsp), %eax
    cmpb $0, (%rbp,%rax,1)
    jne .LminTimeToReachmainloop  # 过期堆项
    movl %r14d, %ecx
    decl %ecx
    cmpl %ecx, %eax
    je .LminTimeToReachfinish
    movb $1, (%rbp,%rax,1)
    # r = u / m, c = u % m
    xorl %edx, %edx
    divl %r13d
    movl %eax, 16(%rsp)
    movl %edx, 20(%rsp)
    movl 32(%rsp), %ecx
    movq (%rbx,%rcx,8), %rax
    movq %rax, 24(%rsp)  # dist[u]
    movl 16(%rsp), %eax  # r
    addl $-1, %eax
    js .LminTimeToReachmacro_RELAX2_1skip
    cmpl %r12d, %eax
    jge .LminTimeToReachmacro_RELAX2_1skip
    movl 20(%rsp), %ecx  # c
    addl $0, %ecx
    js .LminTimeToReachmacro_RELAX2_1skip
    cmpl %r13d, %ecx
    jge .LminTimeToReachmacro_RELAX2_1skip
    imull %r13d, %eax
    addl %ecx, %eax  # v = nr * m + nc
    movl 16(%rsp), %edx
    addl $-1, %edx
    movq (%r15,%rdx,8), %rdx
    movl (%rdx,%rcx,4), %edx  # moveTime[nr][nc]
    movq 24(%rsp), %r8  # dist[u]
    cmpq %rdx, %r8
    cmovlq %rdx, %r8  # max(dist[u], moveTime[v])
    movl 16(%rsp), %r9d
    addl $-1, %r9d
    addl %ecx, %r9d  # nr + nc
    testl $1, %r9d
    jnz .LminTimeToReachmacro_RELAX2_1odd
    addq $2, %r8  # 偶数坐标：本次移动是第偶数步
    jmp .LminTimeToReachmacro_RELAX2_1cost_done
.LminTimeToReachmacro_RELAX2_1odd:
    addq $1, %r8
.LminTimeToReachmacro_RELAX2_1cost_done:
    movq (%rbx,%rax,8), %r9
    cmpq %r9, %r8
    jge .LminTimeToReachmacro_RELAX2_1skip
    movq %r8, (%rbx,%rax,8)
    # push(v) 到二叉堆
    movl 8(%rsp), %edx
    movq (%rsp), %rcx
    movl %eax, (%rcx,%rdx,4)
    incl 8(%rsp)
.LminTimeToReachmacro_RELAX2_1sift:
    testl %edx, %edx
    jz .LminTimeToReachmacro_RELAX2_1skip
    movl %edx, %esi
    decl %esi
    shrl $1, %esi  # parent
    movl (%rcx,%rdx,4), %r8d
    movl (%rcx,%rsi,4), %r9d
    movq (%rbx,%r8,8), %r10
    movq (%rbx,%r9,8), %r11
    cmpq %r11, %r10
    jge .LminTimeToReachmacro_RELAX2_1skip
    movl %r9d, (%rcx,%rdx,4)
    movl %r8d, (%rcx,%rsi,4)
    movl %esi, %edx
    jmp .LminTimeToReachmacro_RELAX2_1sift
.LminTimeToReachmacro_RELAX2_1skip:
    movl 16(%rsp), %eax  # r
    addl $1, %eax
    js .LminTimeToReachmacro_RELAX2_2skip
    cmpl %r12d, %eax
    jge .LminTimeToReachmacro_RELAX2_2skip
    movl 20(%rsp), %ecx  # c
    addl $0, %ecx
    js .LminTimeToReachmacro_RELAX2_2skip
    cmpl %r13d, %ecx
    jge .LminTimeToReachmacro_RELAX2_2skip
    imull %r13d, %eax
    addl %ecx, %eax  # v = nr * m + nc
    movl 16(%rsp), %edx
    addl $1, %edx
    movq (%r15,%rdx,8), %rdx
    movl (%rdx,%rcx,4), %edx  # moveTime[nr][nc]
    movq 24(%rsp), %r8  # dist[u]
    cmpq %rdx, %r8
    cmovlq %rdx, %r8  # max(dist[u], moveTime[v])
    movl 16(%rsp), %r9d
    addl $1, %r9d
    addl %ecx, %r9d  # nr + nc
    testl $1, %r9d
    jnz .LminTimeToReachmacro_RELAX2_2odd
    addq $2, %r8  # 偶数坐标：本次移动是第偶数步
    jmp .LminTimeToReachmacro_RELAX2_2cost_done
.LminTimeToReachmacro_RELAX2_2odd:
    addq $1, %r8
.LminTimeToReachmacro_RELAX2_2cost_done:
    movq (%rbx,%rax,8), %r9
    cmpq %r9, %r8
    jge .LminTimeToReachmacro_RELAX2_2skip
    movq %r8, (%rbx,%rax,8)
    # push(v) 到二叉堆
    movl 8(%rsp), %edx
    movq (%rsp), %rcx
    movl %eax, (%rcx,%rdx,4)
    incl 8(%rsp)
.LminTimeToReachmacro_RELAX2_2sift:
    testl %edx, %edx
    jz .LminTimeToReachmacro_RELAX2_2skip
    movl %edx, %esi
    decl %esi
    shrl $1, %esi  # parent
    movl (%rcx,%rdx,4), %r8d
    movl (%rcx,%rsi,4), %r9d
    movq (%rbx,%r8,8), %r10
    movq (%rbx,%r9,8), %r11
    cmpq %r11, %r10
    jge .LminTimeToReachmacro_RELAX2_2skip
    movl %r9d, (%rcx,%rdx,4)
    movl %r8d, (%rcx,%rsi,4)
    movl %esi, %edx
    jmp .LminTimeToReachmacro_RELAX2_2sift
.LminTimeToReachmacro_RELAX2_2skip:
    movl 16(%rsp), %eax  # r
    addl $0, %eax
    js .LminTimeToReachmacro_RELAX2_3skip
    cmpl %r12d, %eax
    jge .LminTimeToReachmacro_RELAX2_3skip
    movl 20(%rsp), %ecx  # c
    addl $-1, %ecx
    js .LminTimeToReachmacro_RELAX2_3skip
    cmpl %r13d, %ecx
    jge .LminTimeToReachmacro_RELAX2_3skip
    imull %r13d, %eax
    addl %ecx, %eax  # v = nr * m + nc
    movl 16(%rsp), %edx
    addl $0, %edx
    movq (%r15,%rdx,8), %rdx
    movl (%rdx,%rcx,4), %edx  # moveTime[nr][nc]
    movq 24(%rsp), %r8  # dist[u]
    cmpq %rdx, %r8
    cmovlq %rdx, %r8  # max(dist[u], moveTime[v])
    movl 16(%rsp), %r9d
    addl $0, %r9d
    addl %ecx, %r9d  # nr + nc
    testl $1, %r9d
    jnz .LminTimeToReachmacro_RELAX2_3odd
    addq $2, %r8  # 偶数坐标：本次移动是第偶数步
    jmp .LminTimeToReachmacro_RELAX2_3cost_done
.LminTimeToReachmacro_RELAX2_3odd:
    addq $1, %r8
.LminTimeToReachmacro_RELAX2_3cost_done:
    movq (%rbx,%rax,8), %r9
    cmpq %r9, %r8
    jge .LminTimeToReachmacro_RELAX2_3skip
    movq %r8, (%rbx,%rax,8)
    # push(v) 到二叉堆
    movl 8(%rsp), %edx
    movq (%rsp), %rcx
    movl %eax, (%rcx,%rdx,4)
    incl 8(%rsp)
.LminTimeToReachmacro_RELAX2_3sift:
    testl %edx, %edx
    jz .LminTimeToReachmacro_RELAX2_3skip
    movl %edx, %esi
    decl %esi
    shrl $1, %esi  # parent
    movl (%rcx,%rdx,4), %r8d
    movl (%rcx,%rsi,4), %r9d
    movq (%rbx,%r8,8), %r10
    movq (%rbx,%r9,8), %r11
    cmpq %r11, %r10
    jge .LminTimeToReachmacro_RELAX2_3skip
    movl %r9d, (%rcx,%rdx,4)
    movl %r8d, (%rcx,%rsi,4)
    movl %esi, %edx
    jmp .LminTimeToReachmacro_RELAX2_3sift
.LminTimeToReachmacro_RELAX2_3skip:
    movl 16(%rsp), %eax  # r
    addl $0, %eax
    js .LminTimeToReachmacro_RELAX2_4skip
    cmpl %r12d, %eax
    jge .LminTimeToReachmacro_RELAX2_4skip
    movl 20(%rsp), %ecx  # c
    addl $1, %ecx
    js .LminTimeToReachmacro_RELAX2_4skip
    cmpl %r13d, %ecx
    jge .LminTimeToReachmacro_RELAX2_4skip
    imull %r13d, %eax
    addl %ecx, %eax  # v = nr * m + nc
    movl 16(%rsp), %edx
    addl $0, %edx
    movq (%r15,%rdx,8), %rdx
    movl (%rdx,%rcx,4), %edx  # moveTime[nr][nc]
    movq 24(%rsp), %r8  # dist[u]
    cmpq %rdx, %r8
    cmovlq %rdx, %r8  # max(dist[u], moveTime[v])
    movl 16(%rsp), %r9d
    addl $0, %r9d
    addl %ecx, %r9d  # nr + nc
    testl $1, %r9d
    jnz .LminTimeToReachmacro_RELAX2_4odd
    addq $2, %r8  # 偶数坐标：本次移动是第偶数步
    jmp .LminTimeToReachmacro_RELAX2_4cost_done
.LminTimeToReachmacro_RELAX2_4odd:
    addq $1, %r8
.LminTimeToReachmacro_RELAX2_4cost_done:
    movq (%rbx,%rax,8), %r9
    cmpq %r9, %r8
    jge .LminTimeToReachmacro_RELAX2_4skip
    movq %r8, (%rbx,%rax,8)
    # push(v) 到二叉堆
    movl 8(%rsp), %edx
    movq (%rsp), %rcx
    movl %eax, (%rcx,%rdx,4)
    incl 8(%rsp)
.LminTimeToReachmacro_RELAX2_4sift:
    testl %edx, %edx
    jz .LminTimeToReachmacro_RELAX2_4skip
    movl %edx, %esi
    decl %esi
    shrl $1, %esi  # parent
    movl (%rcx,%rdx,4), %r8d
    movl (%rcx,%rsi,4), %r9d
    movq (%rbx,%r8,8), %r10
    movq (%rbx,%r9,8), %r11
    cmpq %r11, %r10
    jge .LminTimeToReachmacro_RELAX2_4skip
    movl %r9d, (%rcx,%rdx,4)
    movl %r8d, (%rcx,%rsi,4)
    movl %esi, %edx
    jmp .LminTimeToReachmacro_RELAX2_4sift
.LminTimeToReachmacro_RELAX2_4skip:
    jmp .LminTimeToReachmainloop
.LminTimeToReachfinish:
    movl %r14d, %ecx
    decl %ecx
    movq (%rbx,%rcx,8), %rax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

