# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3423. Maximum Difference Between Adjacent Elements in a Circular Array
    # int maxAdjacentDistance(int *nums, int numsSize)
    # 对每个 i 计算 |nums[i] - nums[(i+1) % n]|，取最大值。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .text
    .globl maxAdjacentDistance
maxAdjacentDistance:
    xorl %eax, %eax  # best = 0
    xorl %ecx, %ecx  # i
.LmaxAdjacentDistanceloop:
    cmpl %esi, %ecx
    jge .LmaxAdjacentDistancedone
    leal 1(%rcx), %edx  # j = i + 1
    cmpl %esi, %edx
    jne .LmaxAdjacentDistancehave_j
    xorl %edx, %edx  # 环形回绕到 0
.LmaxAdjacentDistancehave_j:
    movl (%rdi,%rcx,4), %r8d
    subl (%rdi,%rdx,4), %r8d
    movl %r8d, %r9d
    sarl $31, %r9d
    xorl %r9d, %r8d
    subl %r9d, %r8d  # r8d = |差值|
    cmpl %eax, %r8d
    cmovgl %r8d, %eax
    incl %ecx
    jmp .LmaxAdjacentDistanceloop
.LmaxAdjacentDistancedone:
    ret
    .section .note.GNU-stack,"",@progbits

