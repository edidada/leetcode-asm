# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1329. Sort the Matrix Diagonally
    # int** diagonalSort(int** mat, int matSize, int* matColSize,
    #                    int* returnSize, int** returnColumnSizes)
    #
    # 复制矩阵后，对每条从「首行」和「首列」出发的对角线取数、插入排序、写回。
    .bss
    .balign 16
buf29:
    .zero 128 * 4
    .text
    .globl diagonalSort
diagonalSort:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $88, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d  # rows
    movl (%rdx), %eax
    movl %eax, (%rsp)  # cols
    movq %rcx, 8(%rsp)
    movq %r8, 16(%rsp)
    movl %r12d, %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, %r15
    movq 16(%rsp), %rdx
    movq %rax, (%rdx)
    xorl %ecx, %ecx
.LdiagonalSortfrc:
    cmpl %r12d, %ecx
    jge .LdiagonalSortmkres
    movl (%rsp), %edx
    movl %edx, (%r15,%rcx,4)
    incl %ecx
    jmp .LdiagonalSortfrc
.LdiagonalSortmkres:
    movl %r12d, %edi
    shll $3, %edi
    call malloc@PLT
    movq %rax, 24(%rsp)
    movq %rax, %r14
    movq 8(%rsp), %rdx
    movl %r12d, (%rdx)
    xorl %ebp, %ebp
.LdiagonalSortrow:
    cmpl %r12d, %ebp
    jge .LdiagonalSortdiagloop
    movl (%rsp), %edi
    shll $2, %edi
    call malloc@PLT
    movq %rax, (%r14,%rbp,8)
    movq (%rbx,%rbp,8), %rsi
    movq %rax, %rdi
    movl (%rsp), %ecx
    cld
    rep movsl
    incl %ebp
    jmp .LdiagonalSortrow
.LdiagonalSortdiagloop:
    movl (%rsp), %eax
    addl %r12d, %eax
    decl %eax
    movl %eax, 40(%rsp)  # 对角线总数
    xorl %r13d, %r13d
.LdiagonalSortdiag:
    cmpl 40(%rsp), %r13d
    jge .LdiagonalSortdone
    movl (%rsp), %eax
    cmpl %eax, %r13d
    jge .LdiagonalSortsecond
    movl $0, 32(%rsp)
    movl %r13d, 36(%rsp)
    jmp .LdiagonalSortgather
.LdiagonalSortsecond:
    movl %r13d, %edx
    subl %eax, %edx
    incl %edx
    movl %edx, 32(%rsp)
    movl $0, 36(%rsp)
.LdiagonalSortgather:
    xorl %ecx, %ecx
    movl 32(%rsp), %r8d
    movl 36(%rsp), %r9d
.LdiagonalSortg1:
    cmpl %r12d, %r8d
    jge .LdiagonalSortgsort
    cmpl (%rsp), %r9d
    jge .LdiagonalSortgsort
    movq (%r14,%r8,8), %rax
    movl (%rax,%r9,4), %edx
    leaq buf29(%rip), %r11
    movl %edx, (%r11,%rcx,4)
    incl %ecx
    incl %r8d
    incl %r9d
    jmp .LdiagonalSortg1
.LdiagonalSortgsort:
    movl $1, %r10d
.LdiagonalSortoi:
    cmpl %ecx, %r10d
    jge .LdiagonalSortwback
    leaq buf29(%rip), %r11
    movl (%r11,%r10,4), %r8d
    movl %r10d, %r9d
.LdiagonalSortpk:
    testl %r9d, %r9d
    jle .LdiagonalSortpl
    movl %r9d, %edx
    decl %edx
    movl (%r11,%rdx,4), %eax
    cmpl %r8d, %eax
    jle .LdiagonalSortpl
    movl %eax, 4(%r11,%rdx,4)
    decl %r9d
    jmp .LdiagonalSortpk
.LdiagonalSortpl:
    movl %r8d, (%r11,%r9,4)
    incl %r10d
    jmp .LdiagonalSortoi
.LdiagonalSortwback:
    movl 32(%rsp), %r8d
    movl 36(%rsp), %r9d
    xorl %r10d, %r10d
.LdiagonalSortw1:
    cmpl %r12d, %r8d
    jge .LdiagonalSortdn
    cmpl (%rsp), %r9d
    jge .LdiagonalSortdn
    movq (%r14,%r8,8), %rax
    leaq buf29(%rip), %r11
    movl (%r11,%r10,4), %edx
    movl %edx, (%rax,%r9,4)
    incl %r10d
    incl %r8d
    incl %r9d
    jmp .LdiagonalSortw1
.LdiagonalSortdn:
    incl %r13d
    jmp .LdiagonalSortdiag
.LdiagonalSortdone:
    movq %r14, %rax
    addq $88, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

