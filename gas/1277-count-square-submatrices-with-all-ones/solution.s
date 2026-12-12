# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1277. Count Square Submatrices with All Ones
    # int countSquares(int** matrix, int matrixSize, int* matrixColSize)
    #
    # dp[i][j] = 以 (i,j) 为右下角的最大全 1 正方形边长
    #          = 1 + min(dp[i-1][j], dp[i][j-1], dp[i-1][j-1])（matrix[i][j]=1）
    .bss
    .balign 16
dp77:
    .zero 90000 * 4
    .text
    .globl countSquares
countSquares:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %r15  # matrix
    movl %esi, %r14d  # rows
    movl (%rdx), %r13d  # cols
    xorl %r12d, %r12d  # 答案
    xorl %ebx, %ebx  # i
.LcountSquaresri:
    cmpl %r14d, %ebx
    jge .LcountSquaresdone
    movq (%r15,%rbx,8), %rbp
    movl %ebx, %r11d
    imull %r13d, %r11d
    xorl %r10d, %r10d
.LcountSquarescj:
    cmpl %r13d, %r10d
    jge .LcountSquaresrin
    movl (%rbp,%r10,4), %eax
    testl %eax, %eax
    jz .LcountSquareszero
    xorl %ecx, %ecx
    testl %ebx, %ebx
    jz .LcountSquaressetone
    testl %r10d, %r10d
    jz .LcountSquaressetone
    movl %r11d, %r8d
    addl %r10d, %r8d
    movslq %r8d, %rdx
    leaq dp77(%rip), %r9
    movl -4(%r9,%rdx,4), %ecx
    movl %r8d, %eax
    subl %r13d, %eax
    movslq %eax, %rax
    movl (%r9,%rax,4), %esi
    cmpl %ecx, %esi
    cmovll %esi, %ecx
    decl %eax
    movslq %eax, %rax
    movl (%r9,%rax,4), %esi
    cmpl %ecx, %esi
    cmovll %esi, %ecx
    incl %ecx
    movl %ecx, (%r9,%rdx,4)
    addl %ecx, %r12d
    incl %r10d
    jmp .LcountSquarescj
.LcountSquareszero:
    xorl %ecx, %ecx
.LcountSquaressetone:
    movl %r11d, %r8d
    addl %r10d, %r8d
    movslq %r8d, %rdx
    leaq dp77(%rip), %r9
    testl %eax, %eax
    jnz .LcountSquaresstore1
    xorl %ecx, %ecx
    jmp .LcountSquaresstore
.LcountSquaresstore1:
    movl $1, %ecx
.LcountSquaresstore:
    movl %ecx, (%r9,%rdx,4)
    addl %ecx, %r12d
    incl %r10d
    jmp .LcountSquarescj
.LcountSquaresrin:
    incl %ebx
    jmp .LcountSquaresri
.LcountSquaresdone:
    movl %r12d, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

