# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2444. Count Subarrays With Fixed Bounds
    # long long countSubarrays(int* nums, int numsSize, int minK, int maxK)
    #
    # 记录最近一个越界下标 bad、最近一次出现 minK/maxK 的下标。
    # 以 i 结尾的合法子数组个数 = min(lastMin, lastMax) - bad。
    .bss
n44:
    .zero 1 * 4
mn44:
    .zero 1 * 4
mx44:
    .zero 1 * 4
    .text
    .globl countSubarrays
countSubarrays:
    pushq %rbx
    pushq %r12
    movl %esi, n44(%rip)
    movl %edx, mn44(%rip)
    movl %ecx, mx44(%rip)
    movq %rdi, %rbx
    xorq %r12, %r12  # ans（64 位）
    movl $-1, %r8d  # bad
    movl $-1, %r9d  # lastMin
    movl $-1, %r10d  # lastMax
    xorl %r11d, %r11d  # i
.LcountSubarraysl:
    cmpl n44(%rip), %r11d
    jge .LcountSubarraysld
    movslq %r11d, %rax
    movl (%rbx,%rax,4), %esi  # v
    cmpl mn44(%rip), %esi
    jl .LcountSubarraysbad
    cmpl mx44(%rip), %esi
    jg .LcountSubarraysbad
    cmpl mn44(%rip), %esi
    jne .LcountSubarraysno1
    movl %r11d, %r9d
.LcountSubarraysno1:
    cmpl mx44(%rip), %esi
    jne .LcountSubarraysno2
    movl %r11d, %r10d
.LcountSubarraysno2:
    movl %r9d, %eax
    cmpl %eax, %r10d
    jge .LcountSubarraysm2
    movl %r10d, %eax
.LcountSubarraysm2:
    subl %r8d, %eax  # m - bad
    jle .LcountSubarraysnx
    movslq %eax, %rax
    addq %rax, %r12
    jmp .LcountSubarraysnx
.LcountSubarraysbad:
    movl %r11d, %r8d
.LcountSubarraysnx:
    incl %r11d
    jmp .LcountSubarraysl
.LcountSubarraysld:
    movq %r12, %rax
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

