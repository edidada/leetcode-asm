# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3381. Maximum Subarray Sum With Length Divisible by K
    # long long maxSubarraySum(int *nums, int numsSize, int k)
    # 前缀和 + 按 (下标 mod k) 维护最小前缀和：
    # 长度是 k 的倍数的子数组满足 j ≡ i (mod k)，
    # 对每个 j 用同余下标里出现过的最小前缀和求最大差值。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .bss
    .balign 8
ms1_minpref:
    .zero 100005 * 8
    .text
    .globl maxSubarraySum
maxSubarraySum:
    pushq %rbx
    pushq %rbp
    movl %edx, %ebp  # k
    leaq ms1_minpref(%rip), %r8
    xorl %ecx, %ecx
    movq $9223372036854775807, %rbx
.LmaxSubarraySuminit:
    cmpl %ebp, %ecx
    jge .LmaxSubarraySuminit_done
    movq %rbx, (%r8,%rcx,8)
    incl %ecx
    jmp .LmaxSubarraySuminit
.LmaxSubarraySuminit_done:
    movq $0, (%r8)  # 前缀 0 的余数为 0
    xorq %r9, %r9  # prefix sum
    movq $9223372036854775808, %r10  # best = LLONG_MIN
    xorl %ecx, %ecx  # j = 0
    xorl %r11d, %r11d  # r = (j+1) mod k
.LmaxSubarraySumloop:
    cmpl %esi, %ecx
    jge .LmaxSubarraySumend
    movslq (%rdi,%rcx,4), %rax
    addq %rax, %r9  # prefix += nums[j]
    incl %r11d
    cmpl %ebp, %r11d
    jl .LmaxSubarraySumr_ok
    xorl %r11d, %r11d
.LmaxSubarraySumr_ok:
    movq (%r8,%r11,8), %rax
    cmpq %rbx, %rax
    je .LmaxSubarraySumupdate
    movq %r9, %rdx
    subq %rax, %rdx
    cmpq %r10, %rdx
    jle .LmaxSubarraySumupdate
    movq %rdx, %r10
.LmaxSubarraySumupdate:
    cmpq %rax, %r9
    jge .LmaxSubarraySumnext
    movq %r9, (%r8,%r11,8)
.LmaxSubarraySumnext:
    incl %ecx
    jmp .LmaxSubarraySumloop
.LmaxSubarraySumend:
    movq $9223372036854775808, %rax
    cmpq %rax, %r10
    jne .LmaxSubarraySumret
    xorl %r10d, %r10d  # k > n 时没有合法子数组
.LmaxSubarraySumret:
    movq %r10, %rax
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

