# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3599. Partition Array to Minimize XOR
    # int minXor(int *nums, int numsSize)
    # 题目接口只传入数组，因此实现为“可分成任意多段（至少一段）”，
    # 使各段 XOR 的最大值最小。
    #
    # dp[i] = 前 i 个元素划分后，各段 XOR 最大值的最小值
    # dp[i] = min_{j < i} max(dp[j], xor(nums[j..i-1]))
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .bss
    .balign 8
px:
    .zero 260 * 4
dp:
    .zero 260 * 8
    .text
    .globl minXor
minXor:
    leaq px(%rip), %r8
    movl $0, (%r8)
    xorl %ecx, %ecx
    xorl %eax, %eax
    # 前缀 XOR
.LminXorpx_loop:
    cmpl %esi, %ecx
    jge .LminXordp_start
    xorl (%rdi,%rcx,4), %eax
    incl %ecx
    movl %eax, (%r8,%rcx,4)
    jmp .LminXorpx_loop
.LminXordp_start:
    leaq dp(%rip), %r9
    movq $0, (%r9)
    movl $1, %ecx
.LminXorouter:
    cmpl %esi, %ecx
    jg .LminXordone
    movq $9223372036854775807, %rax
    xorl %edx, %edx
.LminXorinner:
    cmpl %ecx, %edx
    jge .LminXorset
    movl (%r8,%rcx,4), %r10d
    xorl (%r8,%rdx,4), %r10d
    movslq %r10d, %r10
    movq (%r9,%rdx,8), %r11
    cmpq %r11, %r10
    jle .LminXorhave_max
    movq %r10, %r11
.LminXorhave_max:
    cmpq %rax, %r11
    jge .LminXornext
    movq %r11, %rax
.LminXornext:
    incl %edx
    jmp .LminXorinner
.LminXorset:
    movq %rax, (%r9,%rcx,8)
    incl %ecx
    jmp .LminXorouter
.LminXordone:
    movslq %esi, %rcx
    movl (%r9,%rcx,8), %eax
    ret
    .section .note.GNU-stack,"",@progbits

