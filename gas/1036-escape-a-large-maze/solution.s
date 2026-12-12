# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1036. Escape a Large Maze
    # bool isEscapePossible(int** blocked, int blockedSize, int* blockedColSize,
    #                       int* source, int sourceSize, int* target, int targetSize)
    #
    # 关键结论：blocked 最多 200 个点，能把一个出发点完全围死的最大面积是
    # 200*199/2 = 19900。所以从某点 BFS，只要可达格子数超过 20000，
    # 它就一定能冲出包围。两次 BFS（源到目标、目标到源）都"或到达或冲出"才返回 true。
    #
    # 坐标打包成 r<<20|c，哈希表用 65536 个槽做开放寻址去重。
    .section .rodata
    .balign 4
em_dr:
    .long 0, 0, 1, -1
em_dc:
    .long 1, -1, 0, 0
    .bss
    .balign 8
em_set:
    .zero 65536 * 8
em_q:
    .zero 20050 * 8
em_bk:
    .zero 210 * 8
    .text
    # em_bfs(rdi=源打包, rsi=目标打包, rdx=阻挡数组, ecx=阻挡数) -> eax 1到达/2冲出/0困死
em_bfs:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movq %rdi, %r12
    movq %rsi, %r13
    movq %rdx, %r14
    movl %ecx, %r15d
    leaq em_set(%rip), %rdi
    xorl %eax, %eax
    movl $65536, %ecx
    rep stosq
    leaq em_q(%rip), %rdi
    movq %r12, (%rdi)
    movq %r12, %rax
    incq %rax
    movq %rax, %r8
    movq $11400714819323198485, %rcx
    imulq %rcx, %r8
    shrq $48, %r8
    leaq em_set(%rip), %r9
.Lem_bfspi:
    movq (%r9,%r8,8), %r10
    testq %r10, %r10
    jz .Lem_bfspins
    incq %r8
    andq $65535, %r8
    jmp .Lem_bfspi
.Lem_bfspins:
    movq %rax, (%r9,%r8,8)
    xorl %ebx, %ebx
    movl $1, %ebp
.Lem_bfsl:
    cmpl %ebp, %ebx
    jge .Lem_bfsenclosed
    leaq em_q(%rip), %r9
    movslq %ebx, %rcx
    movq (%r9,%rcx,8), %rax
    incl %ebx
    movq %rax, %rdx
    shrq $20, %rdx
    movl %edx, (%rsp)
    andl $1048575, %eax
    movl %eax, 4(%rsp)
    xorl %r11d, %r11d
.Lem_bfsdir:
    cmpl $4, %r11d
    jge .Lem_bfsl
    movslq %r11d, %rcx
    leaq em_dr(%rip), %r8
    movl (%r8,%rcx,4), %eax
    addl (%rsp), %eax
    movl %eax, %edx
    leaq em_dc(%rip), %r8
    movl (%r8,%rcx,4), %eax
    addl 4(%rsp), %eax
    movl %eax, %r10d
    testl %edx, %edx
    js .Lem_bfsdn
    cmpl $1000000, %edx
    jge .Lem_bfsdn
    testl %r10d, %r10d
    js .Lem_bfsdn
    cmpl $1000000, %r10d
    jge .Lem_bfsdn
    movslq %edx, %rax
    shlq $20, %rax
    movslq %r10d, %rcx
    orq %rcx, %rax
    xorl %r9d, %r9d
.Lem_bfsbl:
    cmpl %r15d, %r9d
    jge .Lem_bfsbld
    leaq em_bk(%rip), %r8
    movslq %r9d, %rcx
    cmpq %rax, (%r8,%rcx,8)
    je .Lem_bfsdn
    incl %r9d
    jmp .Lem_bfsbl
.Lem_bfsbld:
    movq %rax, %r8
    incq %r8
    movq %r8, %rcx
    movq $11400714819323198485, %rdx
    imulq %rdx, %rcx
    shrq $48, %rcx
    leaq em_set(%rip), %r9
.Lem_bfspr:
    movq (%r9,%rcx,8), %rdx
    testq %rdx, %rdx
    jz .Lem_bfsnew
    cmpq %r8, %rdx
    je .Lem_bfsdn
    incq %rcx
    andq $65535, %rcx
    jmp .Lem_bfspr
.Lem_bfsnew:
    movq %r8, (%r9,%rcx,8)
    leaq em_q(%rip), %r9
    movslq %ebp, %rcx
    movq %rax, (%r9,%rcx,8)
    incl %ebp
    cmpq %r13, %rax
    je .Lem_bfsreached
    cmpl $20000, %ebp
    jg .Lem_bfsescaped
.Lem_bfsdn:
    incl %r11d
    jmp .Lem_bfsdir
.Lem_bfsenclosed:
    xorl %eax, %eax
    jmp .Lem_bfsout
.Lem_bfsreached:
    movl $1, %eax
    jmp .Lem_bfsout
.Lem_bfsescaped:
    movl $2, %eax
.Lem_bfsout:
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .globl isEscapePossible
isEscapePossible:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rcx, %r13
    movq %r9, %r14
    xorl %ecx, %ecx
.LisEscapePossibleb:
    cmpl %r12d, %ecx
    jge .LisEscapePossiblebd
    movq (%rbx,%rcx,8), %rax
    movslq (%rax), %rdx
    shlq $20, %rdx
    movl 4(%rax), %r8d
    orq %r8, %rdx
    leaq em_bk(%rip), %r9
    movslq %ecx, %r10
    movq %rdx, (%r9,%r10,8)
    incl %ecx
    jmp .LisEscapePossibleb
.LisEscapePossiblebd:
    movslq (%r13), %rdi
    shlq $20, %rdi
    movl 4(%r13), %eax
    orq %rax, %rdi
    movslq (%r14), %rsi
    shlq $20, %rsi
    movl 4(%r14), %eax
    orq %rax, %rsi
    leaq em_bk(%rip), %rdx
    movl %r12d, %ecx
    call em_bfs
    testl %eax, %eax
    jz .LisEscapePossibleno
    movslq (%r14), %rdi
    shlq $20, %rdi
    movl 4(%r14), %eax
    orq %rax, %rdi
    movslq (%r13), %rsi
    shlq $20, %rsi
    movl 4(%r13), %eax
    orq %rax, %rsi
    leaq em_bk(%rip), %rdx
    movl %r12d, %ecx
    call em_bfs
    testl %eax, %eax
    jz .LisEscapePossibleno
    movl $1, %eax
    jmp .LisEscapePossibleo
.LisEscapePossibleno:
    xorl %eax, %eax
.LisEscapePossibleo:
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

