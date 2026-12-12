# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3739. Count Subarrays With Majority Element II
    # long long countMajoritySubarrays(int* nums, int numsSize, int target)
    #
    .bss
    .balign 4
bt9:
    .zero 200010 * 4
pr9:
    .zero 100005 * 4
    .text
    .globl countMajoritySubarrays
countMajoritySubarrays:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    movl %edx, %r14d
    leaq bt9(%rip), %rdi
    movl $200010, %ecx
    xorl %eax, %eax
    rep stosl
    leaq pr9(%rip), %rbx
    movl $0, (%rbx)
    xorl %ecx, %ecx
.LcountMajoritySubarrayspp:
    cmpl %r13d, %ecx
    jge .LcountMajoritySubarraysppd
    movslq %ecx, %rax
    movslq (%rbx,%rax,4), %rdx
    cmpl %r14d, (%r12,%rax,4)
    jne .LcountMajoritySubarraysneg
    incq %rdx
    jmp .LcountMajoritySubarraysst
.LcountMajoritySubarraysneg:
    decq %rdx
.LcountMajoritySubarraysst:
    movq %rdx, 4(%rbx,%rax,4)
    incl %ecx
    jmp .LcountMajoritySubarrayspp
.LcountMajoritySubarraysppd:
    movl %r13d, %r15d
    incl %r15d
    xorq %rbp, %rbp
    xorl %ecx, %ecx
.LcountMajoritySubarraysq:
    cmpl %r15d, %ecx
    jge .LcountMajoritySubarraysqd
    movslq %ecx, %rax
    movslq (%rbx,%rax,4), %r8
    # 插入 P[j]
    leaq bt9(%rip), %r9
    movl %r8d, %eax
    addl %r13d, %eax
    incl %eax
    movl %eax, %r10d
.LcountMajoritySubarraysins:
    cmpl $200005, %r10d
    jg .LcountMajoritySubarraysinsd
    movslq %r10d, %rdx
    addl $1, (%r9,%rdx,4)
    movl %r10d, %eax
    negl %eax
    andl %r10d, %eax
    addl %eax, %r10d
    jmp .LcountMajoritySubarraysins
.LcountMajoritySubarraysinsd:
    # 查询 < P[j] 的个数
    leaq bt9(%rip), %r9
    movl %r8d, %eax
    addl %r13d, %eax
    movl %eax, %r10d
    xorl %r11d, %r11d
.LcountMajoritySubarraysqq:
    testl %r10d, %r10d
    jle .LcountMajoritySubarraysqqd
    movslq %r10d, %rdx
    movslq (%r9,%rdx,4), %rax
    addq %rax, %r11
    movl %r10d, %eax
    decl %eax
    andl %r10d, %eax
    movl %eax, %r10d
    jmp .LcountMajoritySubarraysqq
.LcountMajoritySubarraysqqd:
    addq %r11, %rbp
    incl %ecx
    jmp .LcountMajoritySubarraysq
.LcountMajoritySubarraysqd:
    movq %rbp, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

