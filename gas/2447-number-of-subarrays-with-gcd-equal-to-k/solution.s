# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2447. Number of Subarrays With GCD Equal to K
    # int subarrayGCD(int* nums, int numsSize, int k)
    .text
    .globl subarrayGCD
subarrayGCD:
    pushq %r12
    pushq %r13
    pushq %r14
    movl %edx, %r12d  # k
    movl %esi, %r13d  # n
    xorl %r14d, %r14d  # ans
    xorl %r9d, %r9d  # i
.LsubarrayGCDi:
    cmpl %r13d, %r9d
    jge .LsubarrayGCDid
    xorl %r10d, %r10d  # g = 0
    movl %r9d, %r11d  # j
.LsubarrayGCDj:
    cmpl %r13d, %r11d
    jge .LsubarrayGCDjd
    movslq %r11d, %rdx
    movl (%rdi,%rdx,4), %ecx  # c
    movl %r10d, %eax
.LsubarrayGCDg:
    testl %ecx, %ecx
    jz .LsubarrayGCDgd
    xorl %edx, %edx
    divl %ecx
    movl %ecx, %eax
    movl %edx, %ecx
    jmp .LsubarrayGCDg
.LsubarrayGCDgd:
    movl %eax, %r10d  # g = gcd(g, c)
    cmpl %r12d, %r10d
    jl .LsubarrayGCDjd  # gcd 单调不增，可提前退出
    jne .LsubarrayGCDnx
    incl %r14d
.LsubarrayGCDnx:
    incl %r11d
    jmp .LsubarrayGCDj
.LsubarrayGCDjd:
    incl %r9d
    jmp .LsubarrayGCDi
.LsubarrayGCDid:
    movl %r14d, %eax
    popq %r14
    popq %r13
    popq %r12
    ret
    .section .note.GNU-stack,"",@progbits

