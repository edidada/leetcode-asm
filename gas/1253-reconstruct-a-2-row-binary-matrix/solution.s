# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1253. Reconstruct a 2-Row Binary Matrix
    # int** reconstructMatrix(int upper, int lower, int* colsum, int colsumSize,
    #                        int* returnSize, int** returnColumnSizes)
    #
    # 先数 2 的列数 c2 与 1 的列数 c1：
    #   必要条件 upper + lower == 2*c2 + c1 且 upper >= c2、lower >= c2。
    # 2 的列两行都填 1；1 的列按剩余额度先填上行再填下行。
    .text
    .globl reconstructMatrix
reconstructMatrix:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $40, %rsp
    movl %edi, %r12d  # upper
    movl %esi, %r13d  # lower
    movq %rdx, %r14  # colsum
    movl %ecx, %r15d  # colsumSize
    movq %r8, %rbx  # returnSize
    movq %r9, %rbp  # returnColumnSizes
    xorl %r8d, %r8d  # c2
    xorl %r9d, %r9d  # c1
    xorl %ecx, %ecx
.LreconstructMatrixcnt:
    cmpl %r15d, %ecx
    jge .LreconstructMatrixchk
    movl (%r14,%rcx,4), %eax
    cmpl $2, %eax
    jne .LreconstructMatrixc1
    incl %r8d
    jmp .LreconstructMatrixcn
.LreconstructMatrixc1:
    cmpl $1, %eax
    jne .LreconstructMatrixcn
    incl %r9d
.LreconstructMatrixcn:
    incl %ecx
    jmp .LreconstructMatrixcnt
.LreconstructMatrixchk:
    leal (%r12d,%r13d,1), %eax
    movl %r8d, %edx
    addl %edx, %edx
    addl %r9d, %edx
    cmpl %edx, %eax
    jne .LreconstructMatrixfail
    cmpl %r8d, %r12d
    jl .LreconstructMatrixfail
    cmpl %r8d, %r13d
    jl .LreconstructMatrixfail
    movl %r8d, 24(%rsp)  # c2（malloc 会破坏 r8/r9，先存栈）
    movl $16, %edi
    call malloc@PLT
    movq %rax, (%rsp)  # rows
    movl %r15d, %eax
    addl %eax, %eax
    movslq %eax, %rdi
    shlq $2, %rdi
    call malloc@PLT
    movq %rax, 8(%rsp)  # 数据块
    movl $8, %edi
    call malloc@PLT
    movq %rax, 16(%rsp)  # rcs
    movq (%rsp), %r10
    movq 8(%rsp), %r11
    movq %r11, (%r10)
    movslq %r15d, %rax
    leaq (%r11,%rax,4), %rax
    movq %rax, 8(%r10)
    movq 16(%rsp), %rcx
    movl %r15d, (%rcx)
    movl %r15d, 4(%rcx)
    movq %rcx, (%rbp)
    movl %r12d, %r8d
    subl 24(%rsp), %r8d  # 剩余可填上行的 1
    movl %r13d, %r9d
    subl 24(%rsp), %r9d  # 剩余可填下行的 1
    movq (%rsp), %r10
    movq (%r10), %r11  # row0
    movq 8(%r10), %rdx  # row1
    xorl %ecx, %ecx
.LreconstructMatrixfl:
    cmpl %r15d, %ecx
    jge .LreconstructMatrixdone
    movl (%r14,%rcx,4), %eax
    movslq %ecx, %rsi
    testl %eax, %eax
    jz .LreconstructMatrixz
    cmpl $2, %eax
    je .LreconstructMatrixtwo
    testl %r8d, %r8d
    jle .LreconstructMatrixone_low
    movl $1, (%r11,%rsi,4)
    decl %r8d
    jmp .LreconstructMatrixfln
.LreconstructMatrixone_low:
    movl $1, (%rdx,%rsi,4)
    decl %r9d
    jmp .LreconstructMatrixfln
.LreconstructMatrixtwo:
    decl %r8d
    decl %r9d
    movl $1, (%r11,%rsi,4)
    movl $1, (%rdx,%rsi,4)
    jmp .LreconstructMatrixfln
.LreconstructMatrixz:
    movl $0, (%r11,%rsi,4)
    movl $0, (%rdx,%rsi,4)
.LreconstructMatrixfln:
    incl %ecx
    jmp .LreconstructMatrixfl
.LreconstructMatrixdone:
    movl $2, (%rbx)
    movq (%rsp), %rax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
.LreconstructMatrixfail:
    movl $0, (%rbx)
    xorl %eax, %eax
    addq $40, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

