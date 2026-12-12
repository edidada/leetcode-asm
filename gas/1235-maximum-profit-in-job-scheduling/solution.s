# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1235. Maximum Profit in Job Scheduling
    # int jobScheduling(int* startTime, int* endTime, int* profit, int n)
    #
    # 每个 job 打成 4 个 int：[start, end, profit, dp]
    # 按 end 升序排序，然后 dp[i] = max(dp[i-1], profit[i] + dp[j])
    # 其中 j 是 end[j] <= start[i] 的最后一个下标（二分查找）。
    .text
    # int job_cmp(const void* a, const void* b) —— 比较 end 字段（偏移 4）
job_cmp:
    movl 4(%rdi), %edx
    movl 4(%rsi), %ecx
    xorl %eax, %eax
    cmpl %ecx, %edx
    je .Ljob_cmpr
    movl $1, %eax
    jg .Ljob_cmpr
    movl $-1, %eax
.Ljob_cmpr:
    ret
    .globl jobScheduling
jobScheduling:
    pushq %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx  # startTime
    movq %rsi, %r12  # endTime
    movq %rdx, %r13  # profit
    movl %ecx, %r14d  # n
    movslq %r14d, %rdi
    shlq $4, %rdi
    call malloc@PLT
    movq %rax, %r15
    xorl %edx, %edx  # 字节偏移
    xorl %ecx, %ecx
.LjobSchedulingfill:
    cmpl %r14d, %ecx
    jge .LjobSchedulingsort
    movl (%rbx,%rcx,4), %eax
    movl %eax, (%r15,%rdx,1)
    movl (%r12,%rcx,4), %eax
    movl %eax, 4(%r15,%rdx,1)
    movl (%r13,%rcx,4), %eax
    movl %eax, 8(%r15,%rdx,1)
    movl $0, 12(%r15,%rdx,1)
    addq $16, %rdx
    incl %ecx
    jmp .LjobSchedulingfill
.LjobSchedulingsort:
    movq %r15, %rdi
    movslq %r14d, %rsi
    movl $16, %edx
    leaq job_cmp(%rip), %rcx
    call qsort@PLT
    xorl %ecx, %ecx  # i
    xorl %r11d, %r11d  # dp[i-1]
.LjobSchedulingdp:
    cmpl %r14d, %ecx
    jge .LjobSchedulingfin
    movslq %ecx, %rax
    shlq $4, %rax
    leaq (%r15,%rax,1), %rbx  # &jobs[i]
    xorl %r8d, %r8d  # lo
    leal -1(%ecx), %r9d  # hi
    movl $-1, %r10d  # best j
.LjobSchedulingbs:
    cmpl %r9d, %r8d
    jg .LjobSchedulingbsd
    leal (%r8d,%r9d,1), %ebp
    sarl $1, %ebp
    movslq %ebp, %rax
    shlq $4, %rax
    movl 4(%r15,%rax,1), %edx  # end[mid]
    cmpl (%rbx), %edx  # <= start[i]
    jg .LjobSchedulingbhi
    movl %ebp, %r10d
    leal 1(%rbp), %r8d
    jmp .LjobSchedulingbs
.LjobSchedulingbhi:
    leal -1(%rbp), %r9d
    jmp .LjobSchedulingbs
.LjobSchedulingbsd:
    movl 8(%rbx), %eax  # profit[i]
    testl %r10d, %r10d
    js .LjobSchedulingcand
    movslq %r10d, %rdx
    shlq $4, %rdx
    addl 12(%r15,%rdx,1), %eax  # + dp[j]
.LjobSchedulingcand:
    cmpl %r11d, %eax
    jge .LjobSchedulingsetv
    movl %r11d, %eax
.LjobSchedulingsetv:
    movl %eax, 12(%rbx)
    movl %eax, %r11d
    incl %ecx
    jmp .LjobSchedulingdp
.LjobSchedulingfin:
    movl %r11d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
    .section .note.GNU-stack,"",@progbits

