# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1343. Number of Sub-arrays of Size K and Average Greater than or Equal to Threshold
    # int numOfSubarrays(int *arr, int arrSize, int k, int threshold)
    # 滑动窗口维护长度为 k 的区间和，与 k*threshold 比较（避免除法误差）。
    #
    # System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k, ecx = threshold
    .text
    .globl numOfSubarrays
numOfSubarrays:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # arr
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    movl %ecx, %r15d  # threshold
    movslq %r14d, %rax
    movslq %r15d, %rdx
    imulq %rdx, %rax  # 目标：k * threshold
    movq %rax, %rbx
    xorq %r9, %r9  # 窗口和
    xorl %r8d, %r8d  # i
    xorl %eax, %eax  # 计数
.LnumOfSubarraysloop:
    cmpl %r13d, %r8d
    jge .LnumOfSubarraysdone
    movslq %r8d, %rdx
    movslq (%r12,%rdx,4), %rcx
    addq %rcx, %r9
    movl %r8d, %ecx
    subl %r14d, %ecx
    jl .LnumOfSubarraysnoremove
    movslq %ecx, %rdx
    movslq (%r12,%rdx,4), %rcx
    subq %rcx, %r9
.LnumOfSubarraysnoremove:
    movl %r8d, %ecx
    subl %r14d, %ecx
    incl %ecx  # 窗口起点下标
    js .LnumOfSubarraysnext  # 窗口还没填满
    cmpq %rbx, %r9
    jl .LnumOfSubarraysnext
    incl %eax
.LnumOfSubarraysnext:
    incl %r8d
    jmp .LnumOfSubarraysloop
.LnumOfSubarraysdone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

