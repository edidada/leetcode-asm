# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1314. Matrix Block Sum
    # int** matrixBlockSum(int** mat, int matSize, int* matColSize, int k,
    #                      int* returnSize, int** returnColumnSizes)
    #
    # 二维前缀和，每个位置按 r±k、c±k 裁剪到边界后 O(1) 求矩形和。
    .bss
    .balign 16
pre14:
    .zero 131072 * 4
    .text
    .globl matrixBlockSum
matrixBlockSum:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $72, %rsp
    movq %rdi, %rbx  # mat
    movl %esi, %r12d  # rows
    movl (%rdx), %eax
    movl %eax, (%rsp)  # cols
    movl %ecx, 8(%rsp)  # k
    movq %r8, 16(%rsp)  # returnSize
    movq %r9, 24(%rsp)  # returnColumnSizes
    incl %eax
    movl %eax, 32(%rsp)  # stride = cols+1
    # 前缀和（(rows+1) x (cols+1)）
    leaq pre14(%rip), %r14
    movl 32(%rsp), %ecx
    movl %r12d, %eax
    incl %eax
    imull %ecx, %eax
    movl %eax, %ecx
    movq %r14, %rdi
    xorl %eax, %eax
    rep stosl
    xorl %r8d, %r8d  # i
.LmatrixBlockSumpx:
    cmpl %r12d, %r8d
    jge .LmatrixBlockSumalloc
    movq (%rbx,%r8,8), %rax
    xorl %r9d, %r9d
.LmatrixBlockSumpc:
    cmpl (%rsp), %r9d
    jge .LmatrixBlockSumpxn
    movl (%rax,%r9,4), %ecx
    # pre[i+1][j+1] = v + pre[i][j+1] + pre[i+1][j] - pre[i][j]
    movl %r8d, %r10d
    incl %r10d
    imull 32(%rsp), %r10d
    addl %r9d, %r10d
    incl %r10d  # idx = (i+1)*stride + (j+1)
    movl %r10d, %r11d
    subl 32(%rsp), %r11d
    movslq %r11d, %r11
    movl (%r14,%r11,4), %edx  # pre[i][j+1]
    addl %edx, %ecx
    movslq %r10d, %r11
    movl -4(%r14,%r11,4), %edx  # pre[i+1][j]
    addl %edx, %ecx
    movl %r10d, %r11d
    subl 32(%rsp), %r11d
    decl %r11d
    movslq %r11d, %r11
    subl (%r14,%r11,4), %ecx  # - pre[i][j]
    movslq %r10d, %r11
    movl %ecx, (%r14,%r11,4)
    incl %r9d
    jmp .LmatrixBlockSumpc
.LmatrixBlockSumpxn:
    incl %r8d
    jmp .LmatrixBlockSumpx
.LmatrixBlockSumalloc:
    # returnColumnSizes
    movl %r12d, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, %r15
    movq 24(%rsp), %rdx
    movq %rax, (%rdx)
    xorl %ecx, %ecx
.LmatrixBlockSumfrc:
    cmpl %r12d, %ecx
    jge .LmatrixBlockSummkres
    movl (%rsp), %edx
    movl %edx, (%r15,%rcx,4)
    incl %ecx
    jmp .LmatrixBlockSumfrc
.LmatrixBlockSummkres:
    movl %r12d, %edi
    shll $3, %edi
    call malloc@PLT
    movq %rax, 40(%rsp)
    movq 16(%rsp), %rdx
    movl %r12d, (%rdx)
    xorl %ebp, %ebp  # i
.LmatrixBlockSumrow:
    cmpl %r12d, %ebp
    jge .LmatrixBlockSumdone
    movl (%rsp), %edi
    shll $2, %edi
    call malloc@PLT
    movq 40(%rsp), %rdx
    movq %rax, (%rdx,%rbp,8)
    # r1 = max(0, i-k), r2 = min(rows-1, i+k)
    movl %ebp, %r8d
    subl 8(%rsp), %r8d
    jns .LmatrixBlockSumr1ok
    xorl %r8d, %r8d
.LmatrixBlockSumr1ok:
    movl %ebp, %r9d
    addl 8(%rsp), %r9d
    movl %r12d, %ecx
    decl %ecx
    cmpl %ecx, %r9d
    jle .LmatrixBlockSumr2ok
    movl %ecx, %r9d
.LmatrixBlockSumr2ok:
    movl %r8d, 48(%rsp)
    movl %r9d, 52(%rsp)
    xorl %ecx, %ecx  # j
.LmatrixBlockSumcol:
    cmpl (%rsp), %ecx
    jge .LmatrixBlockSumrown
    movl %ecx, %r10d
    subl 8(%rsp), %r10d
    jns .LmatrixBlockSumc1ok
    xorl %r10d, %r10d
.LmatrixBlockSumc1ok:
    movl %ecx, %r11d
    addl 8(%rsp), %r11d
    movl (%rsp), %edx
    decl %edx
    cmpl %edx, %r11d
    jle .LmatrixBlockSumc2ok
    movl %edx, %r11d
.LmatrixBlockSumc2ok:
    # sum = pre[r2+1][c2+1] - pre[r1][c2+1] - pre[r2+1][c1] + pre[r1][c1]
    movl 52(%rsp), %edx
    incl %edx
    imull 32(%rsp), %edx
    addl %r11d, %edx
    incl %edx
    movslq %edx, %rsi
    movl (%r14,%rsi,4), %edi
    movl 48(%rsp), %edx
    imull 32(%rsp), %edx
    addl %r11d, %edx
    incl %edx
    movslq %edx, %rsi
    subl (%r14,%rsi,4), %edi
    movl 52(%rsp), %edx
    incl %edx
    imull 32(%rsp), %edx
    addl %r10d, %edx
    movslq %edx, %rsi
    subl (%r14,%rsi,4), %edi
    movl 48(%rsp), %edx
    imull 32(%rsp), %edx
    addl %r10d, %edx
    movslq %edx, %rsi
    addl (%r14,%rsi,4), %edi
    movq 40(%rsp), %rdx
    movq (%rdx,%rbp,8), %rsi
    movl %edi, (%rsi,%rcx,4)
    incl %ecx
    jmp .LmatrixBlockSumcol
.LmatrixBlockSumrown:
    incl %ebp
    jmp .LmatrixBlockSumrow
.LmatrixBlockSumdone:
    movq 40(%rsp), %rax
    addq $72, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

