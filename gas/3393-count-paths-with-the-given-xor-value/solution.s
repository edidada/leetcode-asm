# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3393. Count Paths With the Given XOR Value
    # int countPathsWithXorValue(int **grid, int gridSize, int *gridColSize, int k)
    # 逐格 DP：dp[c][v] 表示到达当前行第 c 列、路径异或值为 v 的方案数。
    # 只允许向右/向下移动，所以按列原地更新：
    # 新值 = 上方 dp[c][v ^ val] + 左方 dp[c-1][v ^ val]，对 1e9+7 取模。
    #
    # System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, ecx = k
    .bss
    .balign 4
pxy_dp:
    .zero 32080 * 4
pxy_tmp:
    .zero 16 * 4
    .text
    .globl countPathsWithXorValue
countPathsWithXorValue:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d  # rows
    movl (%rdx), %r13d  # cols
    movl %ecx, %r14d  # k
    leaq pxy_dp(%rip), %r15
    cmpl $16, %r14d
    jge .LcountPathsWithXorValuezero  # 异或结果一定小于 16
    # 清空 dp（cols * 16 个 int）
    movl %r13d, %ecx
    shll $4, %ecx
    xorl %eax, %eax
.LcountPathsWithXorValueclr:
    testl %ecx, %ecx
    jle .LcountPathsWithXorValueclr_done
    decl %ecx
    movl %eax, (%r15,%rcx,4)
    jmp .LcountPathsWithXorValueclr
.LcountPathsWithXorValueclr_done:
    # 起点 (0, 0)
    movq (%rdi), %r8
    movl (%r8), %edx
    cmpl $16, %edx
    jge .LcountPathsWithXorValuezero
    movl $1, %eax
    movl %edx, %ecx
    movl %eax, (%r15,%rcx,4)
    xorl %ebx, %ebx  # r = 0
.LcountPathsWithXorValuerow:
    cmpl %r12d, %ebx
    jge .LcountPathsWithXorValuefinish
    movq (%rdi,%rbx,8), %r8
    xorl %ebp, %ebp
    testl %ebx, %ebx
    jnz .LcountPathsWithXorValuecol
    movl $1, %ebp  # 第 0 行从第 1 列开始（起点已处理）
.LcountPathsWithXorValuecol:
    cmpl %r13d, %ebp
    jge .LcountPathsWithXorValuenext_row
    movl (%r8,%rbp,4), %r10d  # val
    xorl %ecx, %ecx  # v = 0
.LcountPathsWithXorValuetv:
    movl %ecx, %edx
    xorl %r10d, %edx  # v ^ val
    andl $15, %edx
    xorl %eax, %eax
    testl %ebx, %ebx
    jz .LcountPathsWithXorValueno_up
    movq %rbp, %r9
    shlq $6, %r9
    leaq (%r9,%rdx,4), %r9
    movl (%r15,%r9,1), %esi
    addl %esi, %eax
.LcountPathsWithXorValueno_up:
    testl %ebp, %ebp
    jz .LcountPathsWithXorValueno_left
    movq %rbp, %r9
    shlq $6, %r9
    leaq (%r9,%rdx,4), %r9
    movl -64(%r15,%r9,1), %esi
    addl %esi, %eax
.LcountPathsWithXorValueno_left:
    cmpl $1000000007, %eax
    jl .LcountPathsWithXorValuestore
    subl $1000000007, %eax
.LcountPathsWithXorValuestore:
    leaq pxy_tmp(%rip), %r9
    movl %eax, (%r9,%rcx,4)
    incl %ecx
    cmpl $16, %ecx
    jl .LcountPathsWithXorValuetv
    # 临时数组写回 dp[c]
    leaq pxy_tmp(%rip), %r9
    movq %rbp, %rcx
    shlq $6, %rcx
    movq (%r9), %rax
    movq %rax, (%r15,%rcx,1)
    movq 8(%r9), %rax
    movq %rax, 8(%r15,%rcx,1)
    movq 16(%r9), %rax
    movq %rax, 16(%r15,%rcx,1)
    movq 24(%r9), %rax
    movq %rax, 24(%r15,%rcx,1)
    movq 32(%r9), %rax
    movq %rax, 32(%r15,%rcx,1)
    movq 40(%r9), %rax
    movq %rax, 40(%r15,%rcx,1)
    movq 48(%r9), %rax
    movq %rax, 48(%r15,%rcx,1)
    movq 56(%r9), %rax
    movq %rax, 56(%r15,%rcx,1)
    incl %ebp
    jmp .LcountPathsWithXorValuecol
.LcountPathsWithXorValuenext_row:
    incl %ebx
    jmp .LcountPathsWithXorValuerow
.LcountPathsWithXorValuefinish:
    movq %r13, %rax
    decq %rax
    shlq $6, %rax
    movl %r14d, %ecx
    shll $2, %ecx
    addq %rcx, %rax
    movl (%r15,%rax,1), %eax
    jmp .LcountPathsWithXorValueout
.LcountPathsWithXorValuezero:
    xorl %eax, %eax
.LcountPathsWithXorValueout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

