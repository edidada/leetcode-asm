# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 907. Sum of Subarray Minimums
    # int sumSubarrayMins(int* arr, int arrSize)
    #
    # 单调栈：弹出 j 时，其作为最小值的子数组数为 (j - 左边更小元素位置) * (右边更小或相等位置 - j)。
    .equ MAXN, 40000
    .equ MOD, 1000000007
    .bss
    .balign 4
stk:
    .zero 40000 * 4
    .text
    .globl sumSubarrayMins
sumSubarrayMins:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq stk(%rip), %r13
    xorl %r14d, %r14d  # sp
    xorq %r15, %r15  # 总和
    xorl %ebp, %ebp  # i
.LsumSubarrayMinsloop:
    cmpl %r12d, %ebp
    jg .LsumSubarrayMinsafter
    # 当前值：i<n 取 arr[i]，i==n 视为无穷小（哨兵 0）
    xorl %r8d, %r8d
    cmpl %r12d, %ebp
    jge .LsumSubarrayMinspop
    movslq %ebp, %rax
    movl (%rbx,%rax,4), %r8d
.LsumSubarrayMinspop:
    testl %r14d, %r14d
    jz .LsumSubarrayMinspush
    movslq %r14d, %rax
    movl -4(%r13,%rax,4), %ecx  # 栈顶下标
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    cmpl %r8d, %edx
    jl .LsumSubarrayMinspush
    # 弹出
    decl %r14d
    movslq %r14d, %rax
    movl (%r13,%rax,4), %ecx  # j
    # left = sp>0 ? stk[sp-1] : -1
    movl $-1, %r9d
    testl %r14d, %r14d
    jz .LsumSubarrayMinslset
    movslq %r14d, %rax
    movl -4(%r13,%rax,4), %r9d
.LsumSubarrayMinslset:
    movl %ecx, %eax
    subl %r9d, %eax  # j - left
    movl %ebp, %r10d
    subl %ecx, %r10d  # i - j
    movslq %ecx, %rax
    movslq (%rbx,%rax,4), %r11
    imulq %r11, %r11
    movq %r11, %r11  # 清理
    movslq (%rbx,%rax,4), %r11
    movl %ecx, %eax
    subl %r9d, %eax
    movslq %eax, %rax
    imulq %rax, %r11
    movl %ebp, %r10d
    subl %ecx, %r10d
    movslq %r10d, %r10
    imulq %r10, %r11
    addq %r11, %r15
    movq %r15, %rax
    xorl %edx, %edx
    movl $1000000007, %ecx
    divq %rcx
    movq %rdx, %r15
    jmp .LsumSubarrayMinspop
.LsumSubarrayMinspush:
    cmpl %r12d, %ebp
    jge .LsumSubarrayMinsafter
    movslq %r14d, %rax
    movl %ebp, (%r13,%rax,4)
    incl %r14d
    incl %ebp
    jmp .LsumSubarrayMinsloop
.LsumSubarrayMinsafter:
    movl %r15d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

