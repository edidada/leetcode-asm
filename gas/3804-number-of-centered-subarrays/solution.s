# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3804. Number of Centered Subarrays
    # int centeredSubarrays(int *nums, int numsSize)
    # 枚举所有子数组（n <= 500），维护区间和，再检查和是否等于区间内某个元素。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl centeredSubarrays
centeredSubarrays:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    xorl %r8d, %r8d  # 答案
    xorl %r14d, %r14d  # 左端 i
.LcenteredSubarraysi:
    cmpl %r13d, %r14d
    jge .LcenteredSubarraysfin
    xorq %r11, %r11  # 区间和
    movl %r14d, %ebx  # 右端 j
.LcenteredSubarraysj:
    cmpl %r13d, %ebx
    jge .LcenteredSubarraysinext
    movslq (%r12,%rbx,4), %rax
    addq %rax, %r11
    movl %r14d, %r15d  # 区间内游标 k
.LcenteredSubarraysk:
    cmpl %ebx, %r15d
    jg .LcenteredSubarraysjnext
    movslq (%r12,%r15,4), %rax
    cmpq %r11, %rax
    je .LcenteredSubarraysfound
    incl %r15d
    jmp .LcenteredSubarraysk
.LcenteredSubarraysfound:
    incl %r8d
.LcenteredSubarraysjnext:
    incl %ebx
    jmp .LcenteredSubarraysj
.LcenteredSubarraysinext:
    incl %r14d
    jmp .LcenteredSubarraysi
.LcenteredSubarraysfin:
    movl %r8d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

