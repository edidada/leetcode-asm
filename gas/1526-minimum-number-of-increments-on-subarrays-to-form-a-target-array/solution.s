# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1526. Minimum Number of Increments on Subarrays to Form a Target Array
    # int minNumberOperations(int* target, int targetSize)
    #
    # 答案 = target[0] + Σ max(0, target[i] - target[i-1])。
    .text
    .globl minNumberOperations
minNumberOperations:
    pushq %rbx
    pushq %r12
    movq %rdi, %rbx
    movl %esi, %r12d
    movl (%rbx), %eax
    movl %eax, %r8d  # 答案
    movl %eax, %r9d  # 前一个值
    movl $1, %ecx
.LminNumberOperationsl:
    cmpl %r12d, %ecx
    jge .LminNumberOperationsdn
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    subl %r9d, %edx
    jle .LminNumberOperationsnx
    addl %edx, %r8d
.LminNumberOperationsnx:
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r9d
    incl %ecx
    jmp .LminNumberOperationsl
.LminNumberOperationsdn:
    movl %r8d, %eax
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

