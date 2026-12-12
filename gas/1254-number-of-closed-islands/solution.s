# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1254. Number of Closed Islands
    # int closedIsland(int** grid, int gridSize, int* gridColSize)
    #
    # 先把与边界连通的 0 全部改成 1，再统计剩下的 0 连通块个数。
    .bss
    .balign 16
g_ptr:
    .zero 1 * 8
g_rows:
    .zero 1 * 4
g_cols:
    .zero 1 * 4
stk:
    .zero 20000 * 4
spn:
    .zero 1 * 4
    .text
    .globl closedIsland
closedIsland:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, g_ptr(%rip)
    movl %esi, g_rows(%rip)
    movl (%rdx), %eax
    movl %eax, g_cols(%rip)
    movl %esi, %r12d  # rows
    movl %eax, %r13d  # cols
    # 左右两列
    xorl %r14d, %r14d
.LclosedIslandedge_lr:
    cmpl %r12d, %r14d
    jge .LclosedIslandtop_bot
    movl $0, %edi
    movl %r14d, %esi
    call try
    movl %r13d, %edi
    decl %edi
    movl %r14d, %esi
    call try
    incl %r14d
    jmp .LclosedIslandedge_lr
.LclosedIslandtop_bot:
    xorl %r14d, %r14d
.LclosedIslandedge_tb:
    cmpl %r13d, %r14d
    jge .LclosedIslandcount
    movl %r14d, %edi
    movl $0, %esi
    call try
    movl %r14d, %edi
    movl %r12d, %esi
    decl %esi
    call try
    incl %r14d
    jmp .LclosedIslandedge_tb
.LclosedIslandcount:
    xorl %r15d, %r15d  # 答案
    xorl %r14d, %r14d
.LclosedIslandrl:
    cmpl %r12d, %r14d
    jge .LclosedIslandfin
    xorl %ebx, %ebx
.LclosedIslandcl:
    cmpl %r13d, %ebx
    jge .LclosedIslandrn
    movq g_ptr(%rip), %rax
    movslq %r14d, %rcx
    movq (%rax,%rcx,8), %rcx
    movslq %ebx, %rdx
    cmpl $0, (%rcx,%rdx,4)
    jne .LclosedIslandcn
    movl %ebx, %edi
    movl %r14d, %esi
    call flood
    incl %r15d
.LclosedIslandcn:
    incl %ebx
    jmp .LclosedIslandcl
.LclosedIslandrn:
    incl %r14d
    jmp .LclosedIslandrl
.LclosedIslandfin:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # void try(int c, int r) —— 若为 0 则 flood
try:
    pushq %rdi
    pushq %rsi
    movq g_ptr(%rip), %rax
    movslq %esi, %rcx
    movq (%rax,%rcx,8), %rcx
    movslq %edi, %rdx
    cmpl $0, (%rcx,%rdx,4)
    jne .Ltryout
    call flood
.Ltryout:
    popq %rsi
    popq %rdi
    ret
    # void flood(int c, int r) —— 起点必为 0
flood:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movl %edi, %r12d  # 起始 c
    movl %esi, %r13d  # 起始 r
    movl g_cols(%rip), %r14d
    leaq stk(%rip), %r15
    # 标记起点并入栈
    movq g_ptr(%rip), %rax
    movslq %r13d, %rcx
    movq (%rax,%rcx,8), %rcx
    movslq %r12d, %rdx
    movl $1, (%rcx,%rdx,4)
    movl %r13d, %eax
    imull %r14d, %eax
    addl %r12d, %eax
    movl %eax, (%r15)
    movl $1, spn(%rip)
.Lfloodloop:
    movl spn(%rip), %ecx
    testl %ecx, %ecx
    jz .Lfloodout
    decl %ecx
    movl %ecx, spn(%rip)
    movl (%r15,%rcx,4), %eax  # p
    xorl %edx, %edx
    divl %r14d  # eax=r, edx=c
    movl %eax, %ebx
    movl %edx, %r12d
    # 四个方向
    movl %ebx, %esi
    decl %esi  # r-1
    movl %r12d, %edi
    call .Lfloodpush
    movl %ebx, %esi
    incl %esi
    movl %r12d, %edi
    call .Lfloodpush
    movl %ebx, %esi
    movl %r12d, %edi
    decl %edi
    call .Lfloodpush
    movl %ebx, %esi
    movl %r12d, %edi
    incl %edi
    call .Lfloodpush
    jmp .Lfloodloop
.Lfloodout:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # void push(int c, int r)：越界/非 0 忽略，否则标 1 入栈
.Lfloodpush:
    pushq %rax
    pushq %rcx
    pushq %rdx
    pushq %r10
    pushq %r11
    testl %esi, %esi
    js .Lfloodpout
    cmpl g_rows(%rip), %esi
    jge .Lfloodpout
    testl %edi, %edi
    js .Lfloodpout
    cmpl %r14d, %edi
    jge .Lfloodpout
    movq g_ptr(%rip), %rax
    movslq %esi, %rcx
    movq (%rax,%rcx,8), %rcx
    movslq %edi, %rdx
    cmpl $0, (%rcx,%rdx,4)
    jne .Lfloodpout
    movl $1, (%rcx,%rdx,4)
    movl %esi, %eax
    imull %r14d, %eax
    addl %edi, %eax
    movl spn(%rip), %ecx
    movl %eax, (%r15,%rcx,4)
    incl %ecx
    movl %ecx, spn(%rip)
.Lfloodpout:
    popq %r11
    popq %r10
    popq %rdx
    popq %rcx
    popq %rax
    ret
    .section .note.GNU-stack,"",@progbits

