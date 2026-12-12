# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1391. Check if There is a Valid Path in a Grid
    # bool hasValidPath(int** grid, int gridSize, int* gridColSize)
    #
    # 6 种街道编码为方向掩码（bit0 上、bit1 右、bit2 下、bit3 左），
    # 从 (0,0) 做 DFS：出边方向必须与邻居类型允许的反方向一致。
    .bss
    .balign 16
msk91:
    .zero 8 * 4
vis91:
    .zero 100005 * 4
stk91:
    .zero 100005 * 4
    .data
    .balign 16
drw91:
    .long -1, 0, 1, 0
dcl91:
    .long 0, 1, 0, -1
    .text
    .globl hasValidPath
hasValidPath:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $56, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %r13d
    leaq msk91(%rip), %rsi
    movl $0, (%rsi)
    movl $10, 4(%rsi)
    movl $5, 8(%rsi)
    movl $12, 12(%rsi)
    movl $6, 16(%rsi)
    movl $9, 20(%rsi)
    movl $3, 24(%rsi)
    leaq vis91(%rip), %rdi
    movl $100005, %ecx
    xorl %eax, %eax
    rep stosl
    movl %r12d, %eax
    imull %r13d, %eax
    decl %eax
    movl %eax, (%rsp)
    leaq stk91(%rip), %r8
    movl $0, (%r8)
    movl $1, %r9d
    movl $1, vis91(%rip)
.LhasValidPathdfs:
    testl %r9d, %r9d
    jz .LhasValidPathno
    decl %r9d
    movslq (%r8,%r9,4), %rax
    cmpl (%rsp), %eax
    je .LhasValidPathyes
    xorl %edx, %edx
    movl %r13d, %ecx
    divl %ecx
    movl %eax, %r14d  # r
    movl %edx, %r15d  # c
    movq (%rbx,%r14,8), %rax
    movslq %r15d, %rcx
    movslq (%rax,%rcx,4), %rdx
    leaq msk91(%rip), %rdi
    movl (%rdi,%rdx,4), %r10d
    xorl %r11d, %r11d
.LhasValidPathdir:
    cmpl $4, %r11d
    jge .LhasValidPathdfs
    movl %r11d, 16(%rsp)
    movl %r11d, %ecx
    movl $1, %eax
    shll %cl, %eax
    testl %eax, %r10d
    jz .LhasValidPathdn
    movslq %r11d, %rax
    leaq drw91(%rip), %rdi
    movl %r14d, %edx
    addl (%rdi,%rax,4), %edx
    js .LhasValidPathdn
    cmpl %r12d, %edx
    jge .LhasValidPathdn
    leaq dcl91(%rip), %rdi
    movl %r15d, %ecx
    addl (%rdi,%rax,4), %ecx
    js .LhasValidPathdn
    cmpl %r13d, %ecx
    jge .LhasValidPathdn
    # 目标编号
    movl %edx, %eax
    imull %r13d, %eax
    addl %ecx, %eax
    movl %eax, 8(%rsp)
    # 邻居掩码
    movq (%rbx,%rdx,8), %rdi
    movslq %ecx, %rsi
    movslq (%rdi,%rsi,4), %rsi
    leaq msk91(%rip), %rdi
    movl (%rdi,%rsi,4), %eax
    # 反方向
    movl %r11d, %ecx
    addl $2, %ecx
    andl $3, %ecx
    movl $1, %edx
    shll %cl, %edx
    testl %edx, %eax
    jz .LhasValidPathdn
    movl 8(%rsp), %esi
    leaq vis91(%rip), %rdi
    movslq %esi, %rax
    cmpl $0, (%rdi,%rax,4)
    jne .LhasValidPathdn
    movl $1, (%rdi,%rax,4)
    movl %esi, (%r8,%r9,4)
    incl %r9d
.LhasValidPathdn:
    movl 16(%rsp), %r11d
    incl %r11d
    jmp .LhasValidPathdir
.LhasValidPathyes:
    movl $1, %eax
    jmp .LhasValidPathret
.LhasValidPathno:
    xorl %eax, %eax
.LhasValidPathret:
    addq $56, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

