# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 985. Sum of Even Numbers After Queries
    # int *sumEvenAfterQueries(int *nums, int numsSize, int **queries, int queriesSize,
    #                          int *queriesColSize, int *returnSize)
    # 维护偶数元素之和：每次先把旧值的偶数贡献减掉，改完再把新值的偶数贡献加上。
    #
    # System V AMD64 ABI:
    #   rdi = nums, esi = numsSize, rdx = queries, ecx = queriesSize
    #   r8  = queriesColSize, r9 = returnSize
    .bss
    .balign 8
seq_ans:
    .zero 10005 * 4
    .text
    .globl sumEvenAfterQueries
sumEvenAfterQueries:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # numsSize
    movq %rdx, %r14  # queries
    movl %ecx, %r15d  # queriesSize
    leaq seq_ans(%rip), %rbx
    # 初始偶数之和
    xorl %r10d, %r10d  # sum
    xorl %ecx, %ecx
.LsumEvenAfterQueriessuminit:
    cmpl %r13d, %ecx
    jge .LsumEvenAfterQueriesloopinit
    movslq %ecx, %rax
    movl (%r12,%rax,4), %edx
    testb $1, %dl
    jnz .LsumEvenAfterQueriessumnext
    addl %edx, %r10d
.LsumEvenAfterQueriessumnext:
    incl %ecx
    jmp .LsumEvenAfterQueriessuminit
.LsumEvenAfterQueriesloopinit:
    xorl %ecx, %ecx  # 查询下标
.LsumEvenAfterQueriesloop:
    cmpl %r15d, %ecx
    jge .LsumEvenAfterQueriesdone
    movslq %ecx, %rax
    movq (%r14,%rax,8), %rdx  # [val, idx]
    movl 4(%rdx), %r11d  # idx
    movl (%r12,%r11,4), %esi  # 旧值
    testb $1, %sil
    jnz .LsumEvenAfterQueriesoddold
    subl %esi, %r10d
.LsumEvenAfterQueriesoddold:
    addl (%rdx), %esi  # 新值
    movl %esi, (%r12,%r11,4)
    testb $1, %sil
    jnz .LsumEvenAfterQueriesoddnew
    addl %esi, %r10d
.LsumEvenAfterQueriesoddnew:
    movslq %ecx, %rax
    movl %r10d, (%rbx,%rax,4)
    incl %ecx
    jmp .LsumEvenAfterQueriesloop
.LsumEvenAfterQueriesdone:
    movq %r9, %rax
    movl %r15d, (%rax)
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

