# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 910. Smallest Range II
    # int smallestRangeII(int* nums, int numsSize, int k)
    #
    # 排序后枚举分界点 i：前 i+1 个 +k，其余 -k，此时极差为 max(最大-k, nums[i]+k) - min(nums[0]+k, nums[i+1]-k)。
    .text
cmp_int:
    movl (%rdi), %eax
    movl (%rsi), %edx
    subl %edx, %eax
    ret
    .globl smallestRangeII
smallestRangeII:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %edx, %r13d
    movq %rbx, %rdi
    movslq %r12d, %rsi
    movl $4, %edx
    leaq cmp_int(%rip), %rcx
    call qsort@PLT
    # ans = nums[n-1] - nums[0]
    movl %r12d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %r14d
    movl (%rbx), %eax
    subl %eax, %r14d
    movl %r14d, %r15d  # 当前最优
    movl $0, %ebp
.LsmallestRangeIIsplit:
    movl %r12d, %eax
    decl %eax
    cmpl %eax, %ebp
    jge .LsmallestRangeIIdone
    # hi1 = nums[n-1] - k
    movl %r12d, %eax
    decl %eax
    movslq %eax, %rax
    movl (%rbx,%rax,4), %ecx
    subl %r13d, %ecx
    # hi2 = nums[i] + k
    movslq %ebp, %rax
    movl (%rbx,%rax,4), %edx
    addl %r13d, %edx
    movl %ecx, %eax
    cmpl %eax, %edx
    jle .LsmallestRangeIIhi
    movl %edx, %eax
.LsmallestRangeIIhi:
    # lo1 = nums[0] + k
    movl (%rbx), %ecx
    addl %r13d, %ecx
    # lo2 = nums[i+1] - k
    leal 1(%rbp), %edx
    movslq %edx, %rdx
    movl (%rbx,%rdx,4), %edx
    subl %r13d, %edx
    cmpl %edx, %ecx
    jle .LsmallestRangeIIlo
    movl %edx, %ecx
.LsmallestRangeIIlo:
    subl %ecx, %eax
    cmpl %r15d, %eax
    jge .LsmallestRangeIIn
    movl %eax, %r15d
.LsmallestRangeIIn:
    incl %ebp
    jmp .LsmallestRangeIIsplit
.LsmallestRangeIIdone:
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

