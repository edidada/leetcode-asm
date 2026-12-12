# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3350. Adjacent Increasing Subarrays Detection II
    # int maxIncreasingSubarrays(int *nums, int numsSize)
    # 把数组划分成若干个极大严格递增段。答案来自两种切分：
    #   1. 同一段内切出两段：floor(len / 2)
    #   2. 相邻两段之间切分：min(prevLen, curLen)
    # 扫描一遍，随时更新最大值。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .text
    .globl maxIncreasingSubarrays
maxIncreasingSubarrays:
    cmpl $2, %esi
    jl .LmaxIncreasingSubarrayszero
    xorl %eax, %eax  # answer
    xorl %ecx, %ecx  # 当前段起点
    xorl %edx, %edx  # prev 段长度
    movl $1, %r8d  # i
.LmaxIncreasingSubarraysloop:
    cmpl %esi, %r8d
    jge .LmaxIncreasingSubarrayslast_run
    movl -4(%rdi,%r8,4), %r9d
    movl (%rdi,%r8,4), %r10d
    cmpl %r10d, %r9d
    jl .LmaxIncreasingSubarrayscontinue
    movl %r8d, %r11d
    subl %ecx, %r11d  # 当前段长度
    movl %r11d, %r9d
    shrl $1, %r9d
    cmpl %eax, %r9d
    cmovgl %r9d, %eax
    testl %edx, %edx
    jz .LmaxIncreasingSubarraysno_prev
    movl %edx, %r9d
    cmpl %r11d, %r9d
    cmovgl %r11d, %r9d
    cmpl %eax, %r9d
    cmovgl %r9d, %eax
.LmaxIncreasingSubarraysno_prev:
    movl %r11d, %edx
    movl %r8d, %ecx
.LmaxIncreasingSubarrayscontinue:
    incl %r8d
    jmp .LmaxIncreasingSubarraysloop
.LmaxIncreasingSubarrayslast_run:
    movl %esi, %r11d
    subl %ecx, %r11d
    movl %r11d, %r9d
    shrl $1, %r9d
    cmpl %eax, %r9d
    cmovgl %r9d, %eax
    testl %edx, %edx
    jz .LmaxIncreasingSubarraysret
    movl %edx, %r9d
    cmpl %r11d, %r9d
    cmovgl %r11d, %r9d
    cmpl %eax, %r9d
    cmovgl %r9d, %eax
.LmaxIncreasingSubarraysret:
    ret
.LmaxIncreasingSubarrayszero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

