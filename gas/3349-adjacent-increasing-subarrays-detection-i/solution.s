# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3349. Adjacent Increasing Subarrays Detection I
    # bool hasIncreasingSubarrays(int *nums, int numsSize, int k)
    # 扫描数组维护当前严格递增段的长度 increasing 和上一段长度 prev。
    # 若 increasing >= 2k，或相邻两段长度都 >= k，则存在两个相邻的长度 k
    # 严格递增子数组。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax
    .text
    .globl hasIncreasingSubarrays
hasIncreasingSubarrays:
    movl %edx, %r11d  # k
    cmpl $2, %esi
    jl .LhasIncreasingSubarraysfalse
    movl $1, %eax  # increasing
    xorl %ecx, %ecx  # prev
    movl $1, %edx  # i
.LhasIncreasingSubarraysloop:
    cmpl %esi, %edx
    jge .LhasIncreasingSubarraysfalse
    movl -4(%rdi,%rdx,4), %r8d
    movl (%rdi,%rdx,4), %r9d
    cmpl %r8d, %r9d
    jle .LhasIncreasingSubarraysbreak_run
    incl %eax
    jmp .LhasIncreasingSubarrayscheck
.LhasIncreasingSubarraysbreak_run:
    movl %eax, %ecx  # prev = 旧段长度
    movl $1, %eax  # 新段长度
.LhasIncreasingSubarrayscheck:
    movl %eax, %r10d
    shrl $1, %r10d
    cmpl %r11d, %r10d
    jge .LhasIncreasingSubarraystrue
    cmpl %r11d, %ecx
    jl .LhasIncreasingSubarraysnext
    cmpl %r11d, %eax
    jl .LhasIncreasingSubarraysnext
    jmp .LhasIncreasingSubarraystrue
.LhasIncreasingSubarraysnext:
    incl %edx
    jmp .LhasIncreasingSubarraysloop
.LhasIncreasingSubarraystrue:
    movl $1, %eax
    ret
.LhasIncreasingSubarraysfalse:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

