# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 931. Minimum Falling Path Sum
    # int minFallingPathSum(int** matrix, int matrixSize, int* matrixColSize)
    #
    # 自底向上 DP：dp[j] = matrix[i][j] + min(dp[j-1], dp[j], dp[j+1])。
    .equ MAXN, 110
    .bss
    .balign 4
dp:
    .zero 110 * 4
tmp:
    .zero 110 * 4
    .text
    .globl minFallingPathSum
minFallingPathSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %r13d  # 列数
    # 初始化 dp 为最后一行
    movl %r12d, %eax
    decl %eax
    movslq %eax, %rax
    movq (%rbx,%rax,8), %rsi
    leaq dp(%rip), %rdi
    xorl %ecx, %ecx
.LminFallingPathSuminit:
    cmpl %r13d, %ecx
    jge .LminFallingPathSuminitd
    movslq %ecx, %rax
    movl (%rsi,%rax,4), %edx
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LminFallingPathSuminit
.LminFallingPathSuminitd:
    movl %r12d, %r15d
    subl $2, %r15d  # 行号自底向上
.LminFallingPathSumrow:
    testl %r15d, %r15d
    js .LminFallingPathSumout
    movslq %r15d, %rax
    movq (%rbx,%rax,8), %rsi
    leaq dp(%rip), %rdi
    leaq tmp(%rip), %rbp
    xorl %ecx, %ecx
.LminFallingPathSumcol:
    cmpl %r13d, %ecx
    jge .LminFallingPathSumcold
    # best = dp[j]
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %r8d
    # 左
    testl %ecx, %ecx
    jz .LminFallingPathSumnoleft
    decl %eax
    movslq %eax, %rax
    movl (%rdi,%rax,4), %edx
    cmpl %r8d, %edx
    jle .LminFallingPathSumlmin
    jmp .LminFallingPathSumnoleft
.LminFallingPathSumlmin:
    movl %edx, %r8d
.LminFallingPathSumnoleft:
    # 右
    movl %ecx, %eax
    incl %eax
    cmpl %r13d, %eax
    jge .LminFallingPathSumnoright
    movslq %eax, %rax
    movl (%rdi,%rax,4), %edx
    cmpl %r8d, %edx
    jle .LminFallingPathSumrmin
    jmp .LminFallingPathSumnoright
.LminFallingPathSumrmin:
    movl %edx, %r8d
.LminFallingPathSumnoright:
    movslq %ecx, %rax
    movl (%rsi,%rax,4), %edx
    addl %edx, %r8d
    movl %r8d, (%rbp,%rax,4)
    incl %ecx
    jmp .LminFallingPathSumcol
.LminFallingPathSumcold:
    # tmp -> dp
    leaq tmp(%rip), %rsi
    leaq dp(%rip), %rdi
    xorl %ecx, %ecx
.LminFallingPathSumcp:
    cmpl %r13d, %ecx
    jge .LminFallingPathSumcpd
    movslq %ecx, %rax
    movl (%rsi,%rax,4), %edx
    movl %edx, (%rdi,%rax,4)
    incl %ecx
    jmp .LminFallingPathSumcp
.LminFallingPathSumcpd:
    decl %r15d
    jmp .LminFallingPathSumrow
.LminFallingPathSumout:
    leaq dp(%rip), %rdi
    movl (%rdi), %eax  # 当前最小值
    movl $1, %r8d  # 列下标
.LminFallingPathSummin:
    cmpl %r13d, %r8d
    jge .LminFallingPathSummind
    movslq %r8d, %rcx
    movl (%rdi,%rcx,4), %edx
    cmpl %eax, %edx
    jle .LminFallingPathSummset
    jmp .LminFallingPathSummn
.LminFallingPathSummset:
    movl %edx, %eax
.LminFallingPathSummn:
    incl %r8d
    jmp .LminFallingPathSummin
.LminFallingPathSummind:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

