# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1007. Minimum Domino Rotations For Equal Row
    # int minDominoRotations(int* tops, int topsSize, int* bottoms, int bottomsSize)
    #
    # 候选值只能是 1..6：对每个值统计「让上排全为该值」和「让下排全为该值」所需的交换次数。
    .text
    .globl minDominoRotations
minDominoRotations:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rdx, %r13
    movl $2147483647, %r14d
    movl $1, %r15d
.LminDominoRotationsvl:
    cmpl $6, %r15d
    jg .LminDominoRotationsvd
    xorl %ebp, %ebp
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
.LminDominoRotationsil:
    cmpl %r12d, %r9d
    jge .LminDominoRotationsild
    movslq %r9d, %rax
    movl (%rbx,%rax,4), %ecx
    movl (%r13,%rax,4), %edx
    cmpl %r15d, %ecx
    je .LminDominoRotationstok
    cmpl %r15d, %edx
    jne .LminDominoRotationsbad
    incl %ebp
    jmp .LminDominoRotationsni
.LminDominoRotationstok:
    cmpl %r15d, %edx
    je .LminDominoRotationsni
    incl %r8d
.LminDominoRotationsni:
    incl %r9d
    jmp .LminDominoRotationsil
.LminDominoRotationsbad:
    movl $1, %r10d
.LminDominoRotationsild:
    testl %r10d, %r10d
    jnz .LminDominoRotationsnv
    movl %ebp, %eax
    cmpl %eax, %r8d
    jge .LminDominoRotationsc
    movl %r8d, %eax
.LminDominoRotationsc:
    cmpl %r14d, %eax
    jge .LminDominoRotationsnv
    movl %eax, %r14d
.LminDominoRotationsnv:
    incl %r15d
    jmp .LminDominoRotationsvl
.LminDominoRotationsvd:
    movl %r14d, %eax
    cmpl $2147483647, %r14d
    jne .LminDominoRotationsout
    movl $-1, %eax
.LminDominoRotationsout:
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

