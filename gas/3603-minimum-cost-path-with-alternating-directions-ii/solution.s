# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3603. Minimum Cost Path with Alternating Directions II
    # long long minCost(int m, int n, int **waitCost, int waitCostSize, int *waitCostColSize)
    # 进入格子 (i,j) 的花费为 (i+1)*(j+1)；每一步在奇数秒向右/下移动，
    # 偶数秒原地等待并支付 waitCost。起点 (0,0) 进入后立刻可以移动，
    # 因此起点的等待花费记为 0（只有在起点“停留后再走”才支付）。
    #
    # dp[i][j] = 到达 (i,j) 的最小总花费
    # dp[0][0] = 1
    # dp[i][j] = entry + min(dp[i-1][j] + wait'(i-1,j), dp[i][j-1] + wait'(i,j-1))
    # 其中 wait'(0,0) = 0，其余等于 waitCost。
    #
    # System V AMD64 ABI: rdi = m, esi = n, rdx = waitCost,
    #                     ecx = waitCostSize, r8 = waitCostColSize
    .bss
    .balign 8
dp:
    .zero 100005 * 8
    .text
    .globl minCost
minCost:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movl %edi, %r12d  # m
    movl %esi, %r13d  # n
    movq %rdx, %rbx  # waitCost
    leaq dp(%rip), %r9
    movl %r12d, %eax
    imull %r13d, %eax
    movl %eax, %r15d  # total
    xorl %r10d, %r10d  # i
.LminCostrow:
    cmpl %r12d, %r10d
    jge .LminCostfin
    xorl %r11d, %r11d  # j
.LminCostcol:
    cmpl %r13d, %r11d
    jge .LminCostnext_row
    # k = i * n + j
    movl %r10d, %eax
    imull %r13d, %eax
    addl %r11d, %eax
    movslq %eax, %rax
    movq %rax, (%rsp)
    # entry = (i+1) * (j+1)
    movl %r10d, %eax
    incl %eax
    movl %r11d, %ecx
    incl %ecx
    imull %ecx, %eax
    movslq %eax, %rax
    movq %rax, 8(%rsp)
    # 起点
    testl %r10d, %r10d
    jnz .LminCostnot_start
    testl %r11d, %r11d
    jnz .LminCostnot_start
    movq $1, 16(%rsp)
    jmp .LminCostwrite
.LminCostnot_start:
    movq $9223372036854775807, %rax
    movq %rax, 16(%rsp)  # best = INF
    # 从上方来
    testl %r10d, %r10d
    jz .LminCostno_up
    movq (%rsp), %rax
    subq %r13, %rax
    movq (%r9,%rax,8), %rax
    movq %rax, 24(%rsp)
    xorl %edx, %edx
    movl %r10d, %ecx
    decl %ecx
    jnz .LminCostup_wait
    testl %r11d, %r11d
    jz .LminCostup_ready
.LminCostup_wait:
    movq (%rbx,%rcx,8), %rcx
    movl (%rcx,%r11,4), %edx
.LminCostup_ready:
    movslq %edx, %rdx
    movq 24(%rsp), %rax
    addq %rdx, %rax
    addq 8(%rsp), %rax
    movq %rax, 16(%rsp)
.LminCostno_up:
    # 从左方来
    testl %r11d, %r11d
    jz .LminCostno_left
    movq (%rsp), %rax
    decq %rax
    movq (%r9,%rax,8), %rax
    movq %rax, 24(%rsp)
    xorl %edx, %edx
    testl %r10d, %r10d
    jnz .LminCostleft_wait
    movl %r11d, %ecx
    decl %ecx
    jz .LminCostleft_ready
.LminCostleft_wait:
    movq (%rbx,%r10,8), %rcx
    movl -4(%rcx,%r11,4), %edx
.LminCostleft_ready:
    movslq %edx, %rdx
    movq 24(%rsp), %rax
    addq %rdx, %rax
    addq 8(%rsp), %rax
    cmpq 16(%rsp), %rax
    jge .LminCostno_left
    movq %rax, 16(%rsp)
.LminCostno_left:
.LminCostwrite:
    movq (%rsp), %rax
    movq 16(%rsp), %rdx
    movq %rdx, (%r9,%rax,8)
.LminCostnext_col:
    incl %r11d
    jmp .LminCostcol
.LminCostnext_row:
    incl %r10d
    jmp .LminCostrow
.LminCostfin:
    movl %r15d, %eax
    decl %eax
    movslq %eax, %rax
    movq (%r9,%rax,8), %rax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

