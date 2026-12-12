# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1679. Max Number of K-Sum Pairs
    # int maxOperations(int* nums, int numsSize, int k)
    #
    # 排序后双指针配对，比较用 64 位避免溢出。
    .text
    .globl maxOperations
maxOperations:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movslq %edx, %r13  # k
    movl $1, %ecx
.LmaxOperationsins:
    cmpl %r12d, %ecx
    jge .LmaxOperationsinsd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r8d
    movl %ecx, %r9d
    decl %r9d
.LmaxOperationssh:
    testl %r9d, %r9d
    js .LmaxOperationsshd
    movslq %r9d, %rdx
    movl (%rbx,%rdx,4), %eax
    cmpl %r8d, %eax
    jle .LmaxOperationsshd
    movl %r9d, %r10d
    incl %r10d
    movslq %r10d, %r10
    movl %eax, (%rbx,%r10,4)
    decl %r9d
    jmp .LmaxOperationssh
.LmaxOperationsshd:
    movl %r9d, %r10d
    incl %r10d
    movslq %r10d, %r10
    movl %r8d, (%rbx,%r10,4)
    incl %ecx
    jmp .LmaxOperationsins
.LmaxOperationsinsd:
    xorl %r14d, %r14d  # 配对数
    xorl %ecx, %ecx  # 左指针
    movl %r12d, %r15d
    decl %r15d  # 右指针
.LmaxOperationstw:
    cmpl %r15d, %ecx
    jge .LmaxOperationstwd
    movslq %ecx, %rax
    movslq (%rbx,%rax,4), %r8
    movslq %r15d, %rdx
    movslq (%rbx,%rdx,4), %r9
    movq %r8, %r10
    addq %r9, %r10
    cmpq %r13, %r10
    jl .LmaxOperationsinc_l
    jg .LmaxOperationsdec_r
    incl %r14d
    incl %ecx
    decl %r15d
    jmp .LmaxOperationstw
.LmaxOperationsinc_l:
    incl %ecx
    jmp .LmaxOperationstw
.LmaxOperationsdec_r:
    decl %r15d
    jmp .LmaxOperationstw
.LmaxOperationstwd:
    movl %r14d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

