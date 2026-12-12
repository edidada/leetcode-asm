# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 930. Binary Subarrays With Sum
    # int numSubarraysWithSum(int* nums, int numsSize, int goal)
    #
    # 前缀和计数：和为 goal 的子数组数 = Σ cnt[s] * cnt[s+goal]。
    .equ MAXN, 100001
    .bss
    .balign 4
cnt:
    .zero 100001 * 4
    .text
    .globl numSubarraysWithSum
numSubarraysWithSum:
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
    leaq cnt(%rip), %rdi
    xorl %eax, %eax
    movl %r12d, %ecx
.LnumSubarraysWithSumz:
    testl %ecx, %ecx
    jz .LnumSubarraysWithSumzd
    movl %eax, (%rdi)
    addq $4, %rdi
    decl %ecx
    jmp .LnumSubarraysWithSumz
.LnumSubarraysWithSumzd:
    leaq cnt(%rip), %rdi
    movl %eax, (%rdi)  # cnt[0] = 1（空前缀）
    movl $1, %ecx
    leaq cnt(%rip), %rsi
    incl (%rsi)
    xorl %edx, %edx  # 前缀和
    xorl %r8d, %r8d  # 下标
.LnumSubarraysWithSumsum:
    cmpl %r12d, %r8d
    jge .LnumSubarraysWithSumsumd
    movslq %r8d, %rax
    addl (%rbx,%rax,4), %edx
    movslq %edx, %r9
    incl (%rsi,%r9,4)
    incl %r8d
    jmp .LnumSubarraysWithSumsum
.LnumSubarraysWithSumsumd:
    xorq %r14, %r14  # 答案
    testl %r13d, %r13d
    jnz .LnumSubarraysWithSumpos
    # goal == 0：同一前缀值成对，C(cnt,2)
    xorl %r8d, %r8d
.LnumSubarraysWithSumzloop:
    cmpl %r12d, %r8d
    jg .LnumSubarraysWithSumdone
    movslq %r8d, %rax
    movl (%rsi,%rax,4), %ecx
    movl %ecx, %edx
    decl %edx
    testl %edx, %edx
    js .LnumSubarraysWithSumzn
    movl %ecx, %eax
    imull %edx, %eax
    cdq 
    movl $2, %ecx
    idivl %ecx
    movslq %eax, %rax
    addq %rax, %r14
.LnumSubarraysWithSumzn:
    incl %r8d
    jmp .LnumSubarraysWithSumzloop
.LnumSubarraysWithSumpos:
    xorl %r8d, %r8d  # s
.LnumSubarraysWithSumloop:
    movl %r8d, %eax
    addl %r13d, %eax
    cmpl %r12d, %eax
    jg .LnumSubarraysWithSumdone
    movslq %r8d, %rax
    movl (%rsi,%rax,4), %r9d
    movl %r8d, %eax
    addl %r13d, %eax
    movslq %eax, %rax
    movl (%rsi,%rax,4), %r10d
    movl %r9d, %eax
    imull %r10d, %eax
    movslq %eax, %rax
    addq %rax, %r14
    incl %r8d
    jmp .LnumSubarraysWithSumloop
.LnumSubarraysWithSumdone:
    movq %r14, %rax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

