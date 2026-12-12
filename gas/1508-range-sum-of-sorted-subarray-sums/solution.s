# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1508. Range Sum of Sorted Subarray Sums
    # int rangeSum(int* nums, int numsSize, int n, int left, int right)
    #
    # 生成所有子数组和，排序后取 [left, right] 区间并取模。
    .bss
ss1508:
    .zero 500505 * 4
    .text
cmp1508:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jl .Lcmp1508lt
    jg .Lcmp1508gt
    xorl %eax, %eax
    ret
.Lcmp1508lt:
    movl $-1, %eax
    ret
.Lcmp1508gt:
    movl $1, %eax
    ret
    .globl rangeSum
rangeSum:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $32, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d  # n
    movl %ecx, (%rsp)  # left
    movl %r8d, 4(%rsp)  # right
    leaq ss1508(%rip), %r13
    xorl %r14d, %r14d  # 计数
    xorl %ecx, %ecx
.LrangeSumi:
    cmpl %r12d, %ecx
    jge .LrangeSumid
    xorl %r15d, %r15d
    movl %ecx, %edx
.LrangeSumj:
    cmpl %r12d, %edx
    jge .LrangeSumjn
    movslq %edx, %rax
    addl (%rbx,%rax,4), %r15d
    movslq %r14d, %rax
    movl %r15d, (%r13,%rax,4)
    incl %r14d
    incl %edx
    jmp .LrangeSumj
.LrangeSumjn:
    incl %ecx
    jmp .LrangeSumi
.LrangeSumid:
    movq %r13, %rdi
    movslq %r14d, %rsi
    movl $4, %edx
    leaq cmp1508(%rip), %rcx
    call qsort@PLT
    movl (%rsp), %ecx
    decl %ecx  # left-1
    xorl %r8d, %r8d  # 和
    movl $1000000007, %r9d
.LrangeSumsm:
    cmpl 4(%rsp), %ecx
    jge .LrangeSumsmd
    movslq %ecx, %rax
    movl (%r13,%rax,4), %edx
    addl %edx, %r8d
    movl %r8d, %eax
    subl %r9d, %eax
    cmpl %r9d, %r8d
    jl .LrangeSumsmn
    movl %eax, %r8d
.LrangeSumsmn:
    incl %ecx
    jmp .LrangeSumsm
.LrangeSumsmd:
    movl %r8d, %eax
    addq $32, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

