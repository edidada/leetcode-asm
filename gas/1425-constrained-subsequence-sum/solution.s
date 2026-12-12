# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1425. Constrained Subsequence Sum
    # int constrainedSubsetSum(int* nums, int numsSize, int k)
    #
    # best[i] = nums[i] + max(0, max(best[j], i-k <= j < i))，用单调队列维护窗口最大值。
    .bss
best25:
    .zero 100005 * 4
dq25:
    .zero 100005 * 4
    .text
    .globl constrainedSubsetSum
constrainedSubsetSum:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    leaq dq25(%rip), %r14
    leaq best25(%rip), %r10
    xorl %r8d, %r8d  # head
    xorl %r9d, %r9d  # tail
    movl $2147483648, %r15d  # 答案（取最大 best）
    xorl %ecx, %ecx  # i
.LconstrainedSubsetSuml:
    cmpl %r12d, %ecx
    jge .LconstrainedSubsetSumdn
    movl %ecx, %edx
    subl %r13d, %edx  # i - k
.LconstrainedSubsetSumfr:
    cmpl %r9d, %r8d
    jge .LconstrainedSubsetSumfrd
    movslq %r8d, %rax
    movl (%r14,%rax,4), %esi
    cmpl %edx, %esi
    jge .LconstrainedSubsetSumfrd
    incl %r8d
    jmp .LconstrainedSubsetSumfr
.LconstrainedSubsetSumfrd:
    xorl %esi, %esi  # prev = max(0, best[dq.head])
    cmpl %r9d, %r8d
    jge .LconstrainedSubsetSumpvd
    movslq %r8d, %rax
    movl (%r14,%rax,4), %eax
    movslq %eax, %rax
    movl (%r10,%rax,4), %esi
    testl %esi, %esi
    jns .LconstrainedSubsetSumpvd
    xorl %esi, %esi
.LconstrainedSubsetSumpvd:
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %eax
    addl %esi, %eax  # cur
    movslq %ecx, %rdx
    movl %eax, (%r10,%rdx,4)
    movl %eax, %esi
.LconstrainedSubsetSumpb:
    cmpl %r9d, %r8d
    jge .LconstrainedSubsetSumpbd
    movl %r9d, %edx
    decl %edx
    movslq %edx, %rax
    movl (%r14,%rax,4), %eax
    movslq %eax, %rax
    movl (%r10,%rax,4), %edi
    cmpl %esi, %edi
    jg .LconstrainedSubsetSumpbd
    decl %r9d
    jmp .LconstrainedSubsetSumpb
.LconstrainedSubsetSumpbd:
    movslq %r9d, %rax
    movl %ecx, (%r14,%rax,4)
    incl %r9d
    cmpl %r15d, %esi
    jle .LconstrainedSubsetSumnx
    movl %esi, %r15d
.LconstrainedSubsetSumnx:
    incl %ecx
    jmp .LconstrainedSubsetSuml
.LconstrainedSubsetSumdn:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

