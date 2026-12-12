# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1631. Path With Minimum Effort
    # int minimumEffortPath(int** heights, int heightsSize, int* heightsColSize)
    #
    # 二分答案 D + BFS 连通性判定。
    .bss
vis31:
    .zero 100*100 * 1
que31:
    .zero 100*100 * 4
head31:
    .zero 1 * 4
tail31:
    .zero 1 * 4
    .text
    .globl minimumEffortPath
minimumEffortPath:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    subq $48, %rsp
    movq %rdi, %rbx  # heights
    movl %esi, %r12d  # rows
    movl (%rdx), %eax  # cols
    movl %eax, %r13d
    xorl %r14d, %r14d  # lo
    movl $1000000, %r15d  # hi
.LminimumEffortPathbin:
    cmpl %r15d, %r14d
    jge .LminimumEffortPathbind
    movl %r14d, %eax
    addl %r15d, %eax
    shrl $1, %eax  # mid
    movl %eax, (%rsp)
    movl %eax, %edi
    call reach31
    testl %eax, %eax
    jz .LminimumEffortPathfail
    movl (%rsp), %eax
    movl %eax, %r15d  # hi = mid
    jmp .LminimumEffortPathbin
.LminimumEffortPathfail:
    movl (%rsp), %eax
    leal 1(%rax), %r14d  # lo = mid + 1
    jmp .LminimumEffortPathbin
.LminimumEffortPathbind:
    movl %r14d, %eax
    addq $48, %rsp
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # edi = 阈值；返回 1 表示可达。需要 rbx=heights, r12d=rows, r13d=cols
reach31:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rbp
    movl %edi, %r14d  # 阈值
    # 清空 vis
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, %r15d
    xorl %ecx, %ecx
.Lreach31clr:
    cmpl %r15d, %ecx
    jge .Lreach31clrd
    movslq %ecx, %rdx
    leaq vis31(%rip), %r8
    movb $0, (%r8,%rdx,1)
    incl %ecx
    jmp .Lreach31clr
.Lreach31clrd:
    movb $1, vis31(%rip)
    movl $0, head31(%rip)
    movl $1, tail31(%rip)
    movl $0, que31(%rip)
    # 结束条件检查：1x1
    cmpl $1, %r15d
    jle .Lreach31yes
.Lreach31bfs:
    movl head31(%rip), %eax
    cmpl tail31(%rip), %eax
    jge .Lreach31no
    cdqe 
    leaq que31(%rip), %r8
    movl (%r8,%rax,4), %eax
    incl head31(%rip)
    # 当前坐标
    xorl %edx, %edx
    divl %r13d  # eax=行, edx=列
    movl %eax, %ebp  # r
    movl %edx, %r10d  # c
    # 目标判断
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %ebp
    jne .Lreach31chk
    movl %r13d, %eax
    decl %eax
    cmpl %eax, %r10d
    je .Lreach31yes
.Lreach31chk:
    xorl %ecx, %ecx  # 0:上 1:下 2:左 3:右
.Lreach31dir:
    cmpl $4, %ecx
    jge .Lreach31bfs
    movl %ebp, %esi
    movl %r10d, %edi
    testl %ecx, %ecx
    jnz .Lreach31d1
    decl %esi
    jmp .Lreach31dd
.Lreach31d1:
    cmpl $1, %ecx
    jne .Lreach31d2
    incl %esi
    jmp .Lreach31dd
.Lreach31d2:
    cmpl $2, %ecx
    jne .Lreach31d3
    decl %edi
    jmp .Lreach31dd
.Lreach31d3:
    incl %edi
.Lreach31dd:
    cmpl $0, %esi
    jl .Lreach31dn
    cmpl %r12d, %esi
    jge .Lreach31dn
    cmpl $0, %edi
    jl .Lreach31dn
    cmpl %r13d, %edi
    jge .Lreach31dn
    movl %esi, %eax
    imull %r13d, %eax
    addl %edi, %eax
    cdqe 
    leaq vis31(%rip), %r8
    cmpb $0, (%r8,%rax,1)
    jne .Lreach31dn
    # 高度差（heights 按行索引）
    movslq %ebp, %rax
    movq (%rbx,%rax,8), %rax  # 当前行指针
    movslq %r10d, %rdx
    movl (%rax,%rdx,4), %r9d  # 当前高度
    movslq %esi, %rax
    movq (%rbx,%rax,8), %rax  # 邻居行指针
    movslq %edi, %rdx
    movl (%rax,%rdx,4), %eax  # 邻居高度
    subl %r9d, %eax
    movl %eax, %edx
    sarl $31, %edx
    xorl %edx, %eax
    subl %edx, %eax  # |差|
    cmpl %r14d, %eax
    jg .Lreach31dn
    # 入队
    movl %esi, %eax
    imull %r13d, %eax
    addl %edi, %eax
    cdqe 
    leaq vis31(%rip), %r8
    movb $1, (%r8,%rax,1)
    movl tail31(%rip), %edx
    movslq %edx, %rdx
    leaq que31(%rip), %r8
    movl %eax, (%r8,%rdx,4)
    incl tail31(%rip)
.Lreach31dn:
    incl %ecx
    jmp .Lreach31dir
.Lreach31yes:
    movl $1, %eax
    jmp .Lreach31ret
.Lreach31no:
    xorl %eax, %eax
.Lreach31ret:
    popq %rbp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

