# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3737. Count Subarrays With Majority Element I
    # int countMajoritySubarrays(int* nums, int numsSize, int target)
    #
    .text
    .globl countMajoritySubarrays
countMajoritySubarrays:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    movl %esi, %r12d
    movl %edx, %r13d
    xorl %r8d, %r8d
    xorl %r9d, %r9d
.LcountMajoritySubarraysol:
    cmpl %r12d, %r8d
    jge .LcountMajoritySubarraysod
    movl %r8d, %ebx
    xorl %ebp, %ebp
.LcountMajoritySubarraysir:
    cmpl %r12d, %ebx
    jge .LcountMajoritySubarraysnol
    movslq %ebx, %rax
    cmpl %r13d, (%rdi,%rax,4)
    jne .LcountMajoritySubarraysnn
    incl %ebp
.LcountMajoritySubarraysnn:
    movl %ebx, %eax
    subl %r8d, %eax
    incl %eax
    movl %ebp, %ecx
    addl %ecx, %ecx
    cmpl %eax, %ecx
    jle .LcountMajoritySubarraysnx
    incl %r9d
.LcountMajoritySubarraysnx:
    incl %ebx
    jmp .LcountMajoritySubarraysir
.LcountMajoritySubarraysnol:
    incl %r8d
    jmp .LcountMajoritySubarraysol
.LcountMajoritySubarraysod:
    movl %r9d, %eax
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

