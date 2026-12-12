# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1289. Minimum Falling Path Sum II
    # int minFallingPathSum(int** grid, int gridSize, int* gridColSize)
    #
    # 逐行 DP。当前行的最优转移只可能需要上一行的最小值与次小值：
    # 若列号等于上一行最小值的列号，则用次小值，否则用最小值。
    .bss
    .balign 16
dp89:
    .zero 40000 * 4
    .text
    .globl minFallingPathSum
minFallingPathSum:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r15
    movl %esi, %r14d
    movl (%rdx), %r13d
    leaq dp89(%rip), %r12
    movq (%r15), %rax
    xorl %ecx, %ecx
.LminFallingPathSumf0:
    cmpl %r13d, %ecx
    jge .LminFallingPathSumrows
    movl (%rax,%rcx,4), %edx
    movl %edx, (%r12,%rcx,4)
    incl %ecx
    jmp .LminFallingPathSumf0
.LminFallingPathSumrows:
    movl $1, %ebx
.LminFallingPathSumri:
    cmpl %r14d, %ebx
    jge .LminFallingPathSumlast
    movl $2147483647, %r8d
    movl $2147483647, %r9d
    movl $-1, %r10d
    xorl %ecx, %ecx
.LminFallingPathSummm:
    cmpl %r13d, %ecx
    jge .LminFallingPathSumfill
    movl %ebx, %eax
    decl %eax
    imull %r13d, %eax
    addl %ecx, %eax
    movslq %eax, %rax
    movl (%r12,%rax,4), %edx
    cmpl %r8d, %edx
    jge .LminFallingPathSumnotmin
    movl %r8d, %r9d
    movl %edx, %r8d
    movl %ecx, %r10d
    jmp .LminFallingPathSummn
.LminFallingPathSumnotmin:
    cmpl %r9d, %edx
    jge .LminFallingPathSummn
    movl %edx, %r9d
.LminFallingPathSummn:
    incl %ecx
    jmp .LminFallingPathSummm
.LminFallingPathSumfill:
    movq (%r15,%rbx,8), %rbp
    movl %ebx, %eax
    imull %r13d, %eax
    movslq %eax, %r11
    xorl %ecx, %ecx
.LminFallingPathSumfi:
    cmpl %r13d, %ecx
    jge .LminFallingPathSumrin
    movl %r8d, %edx
    cmpl %r10d, %ecx
    jne .LminFallingPathSumuse
    movl %r9d, %edx
.LminFallingPathSumuse:
    movl (%rbp,%rcx,4), %eax
    addl %eax, %edx
    movslq %ecx, %rax
    addq %r11, %rax
    movl %edx, (%r12,%rax,4)
    incl %ecx
    jmp .LminFallingPathSumfi
.LminFallingPathSumrin:
    incl %ebx
    jmp .LminFallingPathSumri
.LminFallingPathSumlast:
    movl %r14d, %eax
    decl %eax
    imull %r13d, %eax
    movslq %eax, %rdx
    movl $2147483647, %esi
    xorl %ecx, %ecx
.LminFallingPathSumres:
    cmpl %r13d, %ecx
    jge .LminFallingPathSumout
    movslq %ecx, %rax
    addq %rdx, %rax
    movl (%r12,%rax,4), %r8d
    cmpl %esi, %r8d
    jge .LminFallingPathSumnx
    movl %r8d, %esi
.LminFallingPathSumnx:
    incl %ecx
    jmp .LminFallingPathSumres
.LminFallingPathSumout:
    movl %esi, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

