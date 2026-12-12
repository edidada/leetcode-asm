# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3974. Maximum Total Sum of K Selected Elements
    # long long maxSum(int *nums, int numsSize, int k, int mul)
    # 先用 qsort 升序排序，再倒着取 k 个最大的：第 i 个处理的元素乘 max(1, mul - i)。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, ecx = mul
    .text
    .globl maxSum
maxSum:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movl %ecx, %r15d  # mul
    # qsort(nums, n, 4, cmp_int_asc)
    movq %r12, %rdi
    movslq %r13d, %rsi
    movl $4, %edx
    leaq cmp_int_asc(%rip), %rcx
    call qsort@PLT
    xorq %rbx, %rbx  # 总和
    xorl %ebp, %ebp  # i
.LmaxSumloop:
    cmpl %r14d, %ebp
    jge .LmaxSumdone
    # 取第 i 大的元素：nums[n-1-i]
    movl %r13d, %eax
    decl %eax
    subl %ebp, %eax
    cdqe 
    movl (%r12,%rax,4), %r8d
    # 系数 = max(1, mul - i)
    movl %r15d, %r9d
    subl %ebp, %r9d
    cmpl $1, %r9d
    jge .LmaxSummult
    movl $1, %r9d
.LmaxSummult:
    movslq %r8d, %rax
    movslq %r9d, %rdx
    imulq %rdx, %rax
    addq %rax, %rbx
    incl %ebp
    jmp .LmaxSumloop
.LmaxSumdone:
    movq %rbx, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    # int cmp_int_asc(const int *a, const int *b)
cmp_int_asc:
    movl (%rdi), %eax
    movl (%rsi), %edx
    cmpl %edx, %eax
    jl .Lcmp_int_ascless
    jg .Lcmp_int_ascgreater
    xorl %eax, %eax
    ret
.Lcmp_int_ascless:
    movl $-1, %eax
    ret
.Lcmp_int_ascgreater:
    movl $1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

