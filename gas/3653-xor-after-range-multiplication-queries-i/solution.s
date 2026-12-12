# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3653. XOR After Range Multiplication Queries I
    # int xorAfterQueries(int *nums, int numsSize, int **queries, int queriesSize, int *queriesColSize)
    # 数据规模只有 1e3，按题意逐条查询暴力跳步更新，最后整体异或。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = queries, ecx = queriesSize, r8 = queriesColSize
    .text
    .globl xorAfterQueries
xorAfterQueries:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movq %rdx, %r14  # queries
    movl %ecx, %r15d  # q
    xorl %ebx, %ebx
.LxorAfterQueriesqloop:
    cmpl %r15d, %ebx
    jge .LxorAfterQueriesxorall
    movq (%r14,%rbx,8), %rsi
    movl (%rsi), %r8d  # l
    movl 4(%rsi), %r9d  # r
    movl 8(%rsi), %r10d  # k
    movl 12(%rsi), %r11d  # v
.LxorAfterQueriesidx:
    cmpl %r9d, %r8d
    jg .LxorAfterQueriesqnext
    movslq %r8d, %rdi
    movslq (%r12,%rdi,4), %rax
    movslq %r11d, %rcx
    imulq %rcx, %rax
    xorl %edx, %edx
    movq $1000000007, %rcx
    divq %rcx
    movl %edx, (%r12,%rdi,4)
    addl %r10d, %r8d
    jmp .LxorAfterQueriesidx
.LxorAfterQueriesqnext:
    incl %ebx
    jmp .LxorAfterQueriesqloop
.LxorAfterQueriesxorall:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LxorAfterQueriesxl:
    cmpl %r13d, %ecx
    jge .LxorAfterQueriesdone
    movslq %ecx, %rdx
    xorl (%r12,%rdx,4), %eax
    incl %ecx
    jmp .LxorAfterQueriesxl
.LxorAfterQueriesdone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

