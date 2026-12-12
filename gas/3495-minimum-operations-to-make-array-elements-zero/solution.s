# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3495. Minimum Operations to Make Array Elements Zero
    # long long minOperations(int **queries, int queriesSize, int *queriesColSize)
    # 一次操作把两个数变成 floor(x/4)。数 x 需要 ceil(log4(x)) 次单独操作。
    # 区间 [l, r] 的总需求为 need(l..r)，每次操作可配对两个需求，答案即 ceil(need/2)。
    # 用 4 的幂分段计算前缀需求。
    #
    # System V AMD64 ABI:
    #   rdi = queries, esi = queriesSize, rdx = queriesColSize
    .text
    .globl minOperations
minOperations:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %r12  # queries
    movl %esi, %r13d  # queriesSize
    xorl %ebp, %ebp  # ans
    xorl %r15d, %r15d  # 查询下标
.LminOperationsqloop:
    cmpl %r13d, %r15d
    jge .LminOperationsdone
    movslq %r15d, %rcx
    movq (%r12,%rcx,8), %r8  # 行指针
    movl (%r8), %ebx  # l
    movl 4(%r8), %r14d  # r
    movl %r14d, %edi
    call mo_f
    movq %rax, (%rsp)  # f(r)
    movl %ebx, %edi
    decl %edi
    call mo_f  # f(l-1)
    movq (%rsp), %rcx
    subq %rax, %rcx
    addq $1, %rcx
    shrq $1, %rcx  # ceil(total / 2)
    # mx = need(r)：最小的 p 使 4^p > r
    movl $1, %eax
    xorl %edx, %edx
.LminOperationsmx_loop:
    cmpq %r14, %rax
    jg .LminOperationsmx_done
    incl %edx
    shlq $2, %rax
    jmp .LminOperationsmx_loop
.LminOperationsmx_done:
    cmpq %rcx, %rdx
    jle .LminOperationsuse_ceil
    movq %rdx, %rcx
.LminOperationsuse_ceil:
    addq %rcx, %rbp
    incl %r15d
    jmp .LminOperationsqloop
.LminOperationsdone:
    movq %rbp, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # rax = sum_{x=1..n} ceil(log4(x))，n 在 edi，返回 rax。
    # 只破坏 rax, rcx, rdx, rsi, rdi（rdi 只读）。
mo_f:
    xorl %eax, %eax
    testl %edi, %edi
    jle .Lmo_ff_ret
    movl $1, %ecx  # base = 4^k
    movl $1, %edx  # 该段每个数需要的次数
.Lmo_ff_loop:
    cmpq %rdi, %rcx
    jg .Lmo_ff_ret
    movq %rcx, %rsi
    shlq $2, %rsi
    decq %rsi  # base*4 - 1
    cmpq %rdi, %rsi
    jle .Lmo_fhave_end
    movq %rdi, %rsi
.Lmo_fhave_end:
    subq %rcx, %rsi
    incq %rsi  # 段内数量
    imulq %rdx, %rsi
    addq %rsi, %rax
    shlq $2, %rcx
    incl %edx
    jmp .Lmo_ff_loop
.Lmo_ff_ret:
    ret
    .section .note.GNU-stack,"",@progbits

