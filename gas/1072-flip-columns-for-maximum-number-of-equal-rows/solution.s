# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1072. Flip Columns For Maximum Number of Equal Rows
    # int maxEqualRowsAfterFlips(int** matrix, int matrixSize, int* matrixColSize)
    #
    # 翻转某一列会把该列所有行同时取反，所以两行最终能变成一样，当且仅当它们
    # 要么完全相同，要么逐位相反。对每一行统计满足这两种关系的行数，取最大值。
    .text
    .globl maxEqualRowsAfterFlips
maxEqualRowsAfterFlips:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $24, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rdx), %r13d
    xorl %ebp, %ebp
    xorl %r14d, %r14d
.LmaxEqualRowsAfterFlipsi:
    cmpl %r12d, %r14d
    jge .LmaxEqualRowsAfterFlipsid
    movslq %r14d, %rax
    movq (%rbx,%rax,8), %rax
    movq %rax, (%rsp)
    xorl %r15d, %r15d
    xorl %r8d, %r8d
.LmaxEqualRowsAfterFlipsj:
    cmpl %r12d, %r8d
    jge .LmaxEqualRowsAfterFlipsjd
    movslq %r8d, %rax
    movq (%rbx,%rax,8), %r11
    movl $1, %r9d
    movl $1, %r10d
    xorl %ecx, %ecx
.LmaxEqualRowsAfterFlipsc:
    cmpl %r13d, %ecx
    jge .LmaxEqualRowsAfterFlipscd
    movq (%rsp), %rax
    movslq %ecx, %rdx
    movl (%rax,%rdx,4), %edx
    movslq %ecx, %rax
    movl (%r11,%rax,4), %esi
    cmpl %esi, %edx
    jne .LmaxEqualRowsAfterFlipsdiff
    movl $0, %r10d
    jmp .LmaxEqualRowsAfterFlipscn
.LmaxEqualRowsAfterFlipsdiff:
    movl $0, %r9d
.LmaxEqualRowsAfterFlipscn:
    incl %ecx
    jmp .LmaxEqualRowsAfterFlipsc
.LmaxEqualRowsAfterFlipscd:
    orl %r10d, %r9d
    jz .LmaxEqualRowsAfterFlipsjn
    incl %r15d
.LmaxEqualRowsAfterFlipsjn:
    incl %r8d
    jmp .LmaxEqualRowsAfterFlipsj
.LmaxEqualRowsAfterFlipsjd:
    cmpl %ebp, %r15d
    jle .LmaxEqualRowsAfterFlipsin
    movl %r15d, %ebp
.LmaxEqualRowsAfterFlipsin:
    incl %r14d
    jmp .LmaxEqualRowsAfterFlipsi
.LmaxEqualRowsAfterFlipsid:
    movl %ebp, %eax
    addq $24, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

