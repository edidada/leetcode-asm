# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3286. Find a Safe Walk Through a Grid
    # bool findSafeWalk(int **grid, int gridSize, int *gridColSize, int health)
    # 0-1 BFS 求从左上到右下所需的最小伤害（进入 1 格扣 1 点），
    # 若最小伤害 < health 则可行。
    #
    # System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
    #                     ecx = health, 返回值 eax
    .bss
    .balign 16
sw_dist:
    .zero 10000 * 4
sw_deq:
    .zero 65536 * 4
sw_curd:
    .zero 1 * 4
    .section .rodata
sw_dx:
    .byte 1, -1, 0, 0
sw_dy:
    .byte 0, 0, 1, -1
    .text
    .globl findSafeWalk
findSafeWalk:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx  # grid
    movl %esi, %r12d  # m
    movl (%rdx), %r13d  # n
    movl %ecx, %ebp  # health
    leaq sw_dist(%rip), %r14
    movq %r14, %rdi
    movl $1061109567, %eax
    movl $10000, %ecx
    rep stosl
    leaq sw_deq(%rip), %r15
    movq (%rbx), %rax
    movl (%rax), %eax  # grid[0][0]
    movl %eax, (%r14)
    movl $0, (%r15)
    xorl %r8d, %r8d  # head
    movl $1, %r9d  # tail
.LfindSafeWalkbfs:
    cmpl %r9d, %r8d
    je .LfindSafeWalkdone
    movslq (%r15,%r8,4), %r10
    incl %r8d
    andl $65535, %r8d
    movl (%r14,%r10,4), %r11d
    movl %r11d, sw_curd(%rip)
    movl %r10d, %eax
    xorl %edx, %edx
    divl %r13d
    movl %eax, %r10d  # r
    movl %edx, %r11d  # c
    xorl %esi, %esi
.LfindSafeWalkmv:
    leaq sw_dy(%rip), %rax
    movsbl (%rax,%rsi,1), %edi
    addl %r10d, %edi
    cmpl $0, %edi
    jl .LfindSafeWalkmv_next
    cmpl %r12d, %edi
    jge .LfindSafeWalkmv_next
    leaq sw_dx(%rip), %rax
    movsbl (%rax,%rsi,1), %edx
    addl %r11d, %edx
    cmpl $0, %edx
    jl .LfindSafeWalkmv_next
    cmpl %r13d, %edx
    jge .LfindSafeWalkmv_next
    movl %edi, %eax
    imull %r13d, %eax
    addl %edx, %eax  # nidx
    movq (%rbx,%rdi,8), %rcx
    movl (%rcx,%rdx,4), %ecx  # 进入代价
    movl %ecx, %edi
    addl sw_curd(%rip), %ecx
    cmpl (%r14,%rax,4), %ecx
    jge .LfindSafeWalkmv_next
    movl %ecx, (%r14,%rax,4)
    testl %edi, %edi
    jnz .LfindSafeWalkpush_back
    decl %r8d
    andl $65535, %r8d
    movl %eax, (%r15,%r8,4)
    jmp .LfindSafeWalkmv_next
.LfindSafeWalkpush_back:
    movl %eax, (%r15,%r9,4)
    incl %r9d
    andl $65535, %r9d
.LfindSafeWalkmv_next:
    incl %esi
    cmpl $4, %esi
    jl .LfindSafeWalkmv
    jmp .LfindSafeWalkbfs
.LfindSafeWalkdone:
    movl %r12d, %eax
    decl %eax
    imull %r13d, %eax
    addl %r13d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%r14,%rax,4), %eax
    cmpl %ebp, %eax
    setl %al
    movzbl %al, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

