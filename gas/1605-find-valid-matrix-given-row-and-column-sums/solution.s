# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1605. Find Valid Matrix Given Row and Column Sums
    # int** restoreMatrix(int* rowSum, int rowSumSize, int* colSum, int colSumSize, int* returnSize, int** returnColumnSizes)
    #
    # 贪心：每个格子取 min(剩余 rowSum, 剩余 colSum)，然后从对应的和中扣除。
    .bss
grid05:
    .zero 250000 * 4
rowp05:
    .zero 505 * 8
colsz05:
    .zero 505 * 4
    .text
    .globl restoreMatrix
restoreMatrix:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $48, %rsp
    movq %rsp, %rbp
    movq %rdi, %rbx  # rowSum
    movl %esi, %r12d  # m
    movq %rdx, %r13  # colSum
    movl %ecx, %r14d  # n
    movq %r8, (%rbp)  # returnSize
    movq %r9, 8(%rbp)  # returnColumnSizes
    leaq grid05(%rip), %r15
    # 设置 returnColumnSizes
    movq (%rbp), %rax  # returnSize
    movl %r12d, (%rax)
    leaq colsz05(%rip), %r8
    xorl %ecx, %ecx
.LrestoreMatrixrc:
    cmpl %r12d, %ecx
    jge .LrestoreMatrixrcd
    movslq %ecx, %rax
    movl %r14d, (%r8,%rax,4)
    incl %ecx
    jmp .LrestoreMatrixrc
.LrestoreMatrixrcd:
    movq 8(%rbp), %rax  # returnColumnSizes
    movq %r8, (%rax)
    leaq rowp05(%rip), %r9
    xorl %ecx, %ecx
    # 建立行指针
.LrestoreMatrixrp:
    cmpl %r12d, %ecx
    jge .LrestoreMatrixrpd
    movl %ecx, %eax
    imull %r14d, %eax
    movslq %eax, %rax
    leaq (%r15,%rax,4), %rdx
    movslq %ecx, %rcx
    movq %rdx, (%r9,%rcx,8)
    incl %ecx
    jmp .LrestoreMatrixrp
.LrestoreMatrixrpd:
    # 填充
    xorl %r10d, %r10d  # i
.LrestoreMatrixri:
    cmpl %r12d, %r10d
    jge .LrestoreMatrixrid
    xorl %r11d, %r11d  # j
.LrestoreMatrixcj:
    cmpl %r14d, %r11d
    jge .LrestoreMatrixcjd
    movslq %r10d, %rax
    movl (%rbx,%rax,4), %eax  # rv
    movslq %r11d, %rdx
    movl (%r13,%rdx,4), %edx  # cv
    cmpl %edx, %eax
    jle .LrestoreMatrixuse1
    movl %edx, %eax
.LrestoreMatrixuse1:
    # grid[i][j] = eax
    movslq %r10d, %rcx
    movq (%r9,%rcx,8), %rcx
    movslq %r11d, %rdx
    movl %eax, (%rcx,%rdx,4)
    # rowSum[i] -= eax; colSum[j] -= eax
    movslq %r10d, %rcx
    subl %eax, (%rbx,%rcx,4)
    movslq %r11d, %rcx
    subl %eax, (%r13,%rcx,4)
    incl %r11d
    jmp .LrestoreMatrixcj
.LrestoreMatrixcjd:
    incl %r10d
    jmp .LrestoreMatrixri
.LrestoreMatrixrid:
    leaq rowp05(%rip), %rax
    addq $48, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

