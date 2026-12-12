# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1594. Maximum Non Negative Product in a Matrix
    # int maxProductPath(int** grid, int gridSize, int* gridColSize)
    #
    # 每个格子同时记录最大、最小乘积（负数乘负数可能变最大）。
    .bss
mx94:
    .zero 400 * 8
mn94:
    .zero 400 * 8
    .text
    .globl maxProductPath
maxProductPath:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $96, %rsp
    movq %rsp, %rbp
    movq %rdi, %rbx
    movl %esi, %r12d  # 行
    movl (%rdx), %r13d  # 列
    leaq mx94(%rip), %r14
    leaq mn94(%rip), %r15
    xorl %r8d, %r8d  # i
.LmaxProductPathi:
    cmpl %r12d, %r8d
    jge .LmaxProductPathid
    xorl %r9d, %r9d  # j
.LmaxProductPathj:
    cmpl %r13d, %r9d
    jge .LmaxProductPathjd
    movq %r8, (%rbp)
    movq %r9, 8(%rbp)
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %rax
    movslq %r9d, %rcx
    movslq (%rax,%rcx,4), %rcx  # v
    movq %rcx, 16(%rbp)
    movl %r8d, %eax
    imull %r13d, %eax
    addl %r9d, %eax
    cdqe 
    movq %rax, 24(%rbp)  # 线性下标
    testl %r8d, %r8d
    jnz .LmaxProductPathcalc
    testl %r9d, %r9d
    jnz .LmaxProductPathcalc
    movq %rcx, (%r14,%rax,8)
    movq %rcx, (%r15,%rax,8)
    jmp .LmaxProductPathnx
.LmaxProductPathcalc:
    movq $9223372036854775807, %rax
    negq %rax
    movq %rax, %r10  # best_max 初始为 -INF
    movq $9223372036854775807, %r11  # best_min 初始为 +INF
    # 上方
    testl %r8d, %r8d
    jz .LmaxProductPathnoup
    movl %r8d, %eax
    decl %eax
    imull %r13d, %eax
    addl %r9d, %eax
    cdqe 
    movq (%r14,%rax,8), %rdi  # a
    movq (%r15,%rax,8), %rsi  # b
    movq 16(%rbp), %rcx
    movq %rdi, %rax
    imulq %rcx, %rax
    call upd94
    movq %rsi, %rax
    imulq %rcx, %rax
    call upd94
.LmaxProductPathnoup:
    # 左方
    testl %r9d, %r9d
    jz .LmaxProductPathnoleft
    movl %r8d, %eax
    imull %r13d, %eax
    addl %r9d, %eax
    decl %eax
    cdqe 
    movq (%r14,%rax,8), %rdi
    movq (%r15,%rax,8), %rsi
    movq 16(%rbp), %rcx
    movq %rdi, %rax
    imulq %rcx, %rax
    call upd94
    movq %rsi, %rax
    imulq %rcx, %rax
    call upd94
.LmaxProductPathnoleft:
    movq 24(%rbp), %rax
    movq %r10, (%r14,%rax,8)
    movq %r11, (%r15,%rax,8)
.LmaxProductPathnx:
    movq (%rbp), %r8
    movq 8(%rbp), %r9
    incl %r9d
    jmp .LmaxProductPathj
.LmaxProductPathjd:
    incl %r8d
    jmp .LmaxProductPathi
.LmaxProductPathid:
    movl %r12d, %eax
    decl %eax
    imull %r13d, %eax
    movl %r13d, %ecx
    decl %ecx
    addl %ecx, %eax
    cdqe 
    movq (%r14,%rax,8), %rax
    testq %rax, %rax
    js .LmaxProductPathneg
    movq $1000000007, %rcx
    xorl %edx, %edx
    divq %rcx
    movl %edx, %eax
    jmp .LmaxProductPathret
.LmaxProductPathneg:
    movl $-1, %eax
.LmaxProductPathret:
    addq $96, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    # rax = 候选，更新 r10（最大）/ r11（最小）
upd94:
    cmpq %r10, %rax
    jle .Lupd94n1
    movq %rax, %r10
.Lupd94n1:
    cmpq %r11, %rax
    jge .Lupd94n2
    movq %rax, %r11
.Lupd94n2:
    ret
    .section .note.GNU-stack,"",@progbits

