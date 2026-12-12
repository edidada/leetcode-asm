# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3834. Merge Adjacent Equal Elements
    # long long *mergeAdjacent(int *nums, int numsSize, int *returnSize)
    # 用栈式合并：每来一个值 x，若栈顶与 x 相等就弹出并把栈顶累加到 x，重复；
    # 否则把 x 入栈。合并顺序不影响最终结果。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize
    .bss
    .balign 8
ma_stack:
    .zero 100005 * 8
    .text
    .globl mergeAdjacent
mergeAdjacent:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movq %rdx, %r15  # returnSize
    leaq ma_stack(%rip), %r14
    xorl %ebx, %ebx  # 栈内元素个数
    xorl %ecx, %ecx
.LmergeAdjacentloop:
    cmpl %r13d, %ecx
    jge .LmergeAdjacentfin
    movslq (%r12,%rcx,4), %r8  # 当前值
.LmergeAdjacentmerge:
    testl %ebx, %ebx
    jz .LmergeAdjacentpush
    movslq %ebx, %rax
    movq -8(%r14,%rax,8), %r9
    cmpq %r8, %r9
    jne .LmergeAdjacentpush
    addq %r9, %r8
    decl %ebx
    jmp .LmergeAdjacentmerge
.LmergeAdjacentpush:
    movslq %ebx, %rax
    movq %r8, (%r14,%rax,8)
    incl %ebx
    incl %ecx
    jmp .LmergeAdjacentloop
.LmergeAdjacentfin:
    movl %ebx, (%r15)
    movq %r14, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

