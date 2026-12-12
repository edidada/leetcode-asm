# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3566. Partition Array into Two Equal Product Subsets
    # bool checkEqualPartitions(int *nums, int numsSize, int target)
    # 每个数必须分到两个集合之一。递归枚举两种放法，并在乘积超过 target 时
    # 剪枝。所有数分配完后检查两个乘积是否都等于 target。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target
    .text
    .globl checkEqualPartitions
checkEqualPartitions:
    movslq %edx, %r9  # 64 位 target
    xorl %edx, %edx  # idx = 0
    movl $1, %ecx  # 第一个集合的乘积
    movl $1, %r8d  # 第二个集合的乘积
    jmp check_dfs
    # bool check_dfs(nums, n, idx, p1, p2, target)
    # rdi = nums, esi = n, edx = idx, rcx = p1, r8 = p2, r9 = target
check_dfs:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $16, %rsp
    movq %rdi, %r12
    movl %esi, %r13d
    movl %edx, %r14d
    movq %rcx, %r15
    movq %r8, %rbx
    movq %r9, (%rsp)
    cmpl %r13d, %r14d
    jne .Lcheck_dfsrecurse
    xorl %eax, %eax
    cmpq (%rsp), %r15
    jne .Lcheck_dfsret
    cmpq (%rsp), %rbx
    jne .Lcheck_dfsret
    movl $1, %eax
    jmp .Lcheck_dfsret
.Lcheck_dfsrecurse:
    movslq (%r12,%r14,4), %r10
    movq %r15, %rax
    imulq %r10, %rax
    cmpq (%rsp), %rax
    jg .Lcheck_dfstry_second
    movq %r12, %rdi
    movl %r13d, %esi
    leal 1(%r14), %edx
    movq %rax, %rcx
    movq %rbx, %r8
    movq (%rsp), %r9
    call check_dfs
    testl %eax, %eax
    jnz .Lcheck_dfsret
.Lcheck_dfstry_second:
    movslq (%r12,%r14,4), %r10
    movq %rbx, %rax
    imulq %r10, %rax
    cmpq (%rsp), %rax
    jg .Lcheck_dfsfail
    movq %r12, %rdi
    movl %r13d, %esi
    leal 1(%r14), %edx
    movq %r15, %rcx
    movq %rax, %r8
    movq (%rsp), %r9
    call check_dfs
    testl %eax, %eax
    jnz .Lcheck_dfsret
.Lcheck_dfsfail:
    xorl %eax, %eax
.Lcheck_dfsret:
    addq $16, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

