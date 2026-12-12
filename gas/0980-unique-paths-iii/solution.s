# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 980. Unique Paths III
    # int uniquePathsIII(int** grid, int gridSize, int* gridColSize)
    #
    # 回溯 DFS：从起点出发，经过每个空格一次，最后到达终点。
    # 进入空格前临时标成 3（已访问），返回时还原；到达终点且剩余待访问格数为 0 时计数。
    .bss
    .balign 8
gp:
    .zero 1 * 8
grows:
    .zero 1 * 4
gcols:
    .zero 1 * 4
    .text
    .globl uniquePathsIII
uniquePathsIII:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, gp(%rip)
    movl %esi, grows(%rip)
    movl (%rdx), %eax
    movl %eax, gcols(%rip)
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %eax, %r13d  # cols
    xorl %r14d, %r14d  # 非障碍格数
    movl $-1, %r15d  # 起点行
    xorl %ebp, %ebp  # 起点列
    xorl %r8d, %r8d  # r
.LuniquePathsIIIrow:
    cmpl %r12d, %r8d
    jge .LuniquePathsIIIrowd
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %rsi
    xorl %r9d, %r9d  # c
.LuniquePathsIIIcol:
    cmpl %r13d, %r9d
    jge .LuniquePathsIIIcold
    movslq %r9d, %rax
    movl (%rsi,%rax,4), %edx
    cmpl $-1, %edx
    je .LuniquePathsIIIcn
    incl %r14d
    cmpl $1, %edx
    jne .LuniquePathsIIIcn
    movl %r8d, %r15d
    movl %r9d, %ebp
.LuniquePathsIIIcn:
    incl %r9d
    jmp .LuniquePathsIIIcol
.LuniquePathsIIIcold:
    incl %r8d
    jmp .LuniquePathsIIIrow
.LuniquePathsIIIrowd:
    movl %r15d, %edi
    movl %ebp, %esi
    movl %r14d, %edx
    decl %edx
    call solve
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # solve(edi=r, esi=c, edx=remain) -> eax 路径数
    # 栈帧：[rsp]=计数 [rsp+4]=方向 [rsp+8]=nr [rsp+12]=nc [rsp+16]=行指针
solve:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movl %edi, %ebx  # r
    movl %esi, %ebp  # c
    movl %edx, %r12d  # remain
    movq gp(%rip), %r13
    movl gcols(%rip), %r14d
    # 当前格
    movslq %ebx, %rdx
    movq (%r13,%rdx,8), %rdx
    movslq %ebp, %rcx
    cmpl $2, (%rdx,%rcx,4)
    jne .LuniquePathsIIIgo
    xorl %eax, %eax
    testl %r12d, %r12d
    jnz .LuniquePathsIIIout
    movl $1, %eax
    jmp .LuniquePathsIIIout
.LuniquePathsIIIgo:
    movl $0, (%rsp)
    movl $0, 4(%rsp)
.LuniquePathsIIIdir:
    movl 4(%rsp), %ecx
    cmpl $4, %ecx
    jge .LuniquePathsIIIend
    movl %ebx, %eax
    movl %ebp, %r8d
    cmpl $0, %ecx
    jne .LuniquePathsIIId1
    decl %eax
    jmp .LuniquePathsIIIchk
.LuniquePathsIIId1:
    cmpl $1, %ecx
    jne .LuniquePathsIIId2
    incl %eax
    jmp .LuniquePathsIIIchk
.LuniquePathsIIId2:
    cmpl $2, %ecx
    jne .LuniquePathsIIId3
    decl %r8d
    jmp .LuniquePathsIIIchk
.LuniquePathsIIId3:
    incl %r8d
.LuniquePathsIIIchk:
    testl %eax, %eax
    js .LuniquePathsIIIdn
    movl grows(%rip), %edx
    cmpl %edx, %eax
    jge .LuniquePathsIIIdn
    testl %r8d, %r8d
    js .LuniquePathsIIIdn
    cmpl %r14d, %r8d
    jge .LuniquePathsIIIdn
    movl %eax, 8(%rsp)
    movl %r8d, 12(%rsp)
    movslq %eax, %rdx
    movq (%r13,%rdx,8), %rdx
    movq %rdx, 16(%rsp)
    movslq %r8d, %rcx
    movl (%rdx,%rcx,4), %ecx
    cmpl $0, %ecx
    jne .LuniquePathsIIIisend
    # 空格：标 3、递归、还原
    movslq %r8d, %rcx
    movl $3, (%rdx,%rcx,4)
    movl %eax, %edi
    movl %r8d, %esi
    movl %r12d, %edx
    decl %edx
    call solve
    movl (%rsp), %ecx
    addl %eax, %ecx
    movl %ecx, (%rsp)
    movq 16(%rsp), %rdx
    movslq 12(%rsp), %rcx
    movl $0, (%rdx,%rcx,4)
    jmp .LuniquePathsIIIdn
.LuniquePathsIIIisend:
    cmpl $2, %ecx
    jne .LuniquePathsIIIdn
    movl 8(%rsp), %edi
    movl 12(%rsp), %esi
    movl %r12d, %edx
    decl %edx
    call solve
    movl (%rsp), %ecx
    addl %eax, %ecx
    movl %ecx, (%rsp)
.LuniquePathsIIIdn:
    movl 4(%rsp), %ecx
    incl %ecx
    movl %ecx, 4(%rsp)
    jmp .LuniquePathsIIIdir
.LuniquePathsIIIend:
    movl (%rsp), %eax
.LuniquePathsIIIout:
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

