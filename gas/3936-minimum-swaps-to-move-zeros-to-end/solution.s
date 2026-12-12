# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3936. Minimum Swaps to Move Zeros to End
    # int minimumSwaps(int *nums, int numsSize)
    # 统计 0 的个数 z，数组末尾 z 个位置里每个非 0 都需要一次交换，次数即为答案。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl minimumSwaps
minimumSwaps:
    xorl %r8d, %r8d  # 0 的个数
    xorl %ecx, %ecx
.LminimumSwapscount:
    cmpl %esi, %ecx
    jge .LminimumSwapstail
    movl (%rdi,%rcx,4), %eax
    testl %eax, %eax
    jnz .LminimumSwapsskip
    incl %r8d
.LminimumSwapsskip:
    incl %ecx
    jmp .LminimumSwapscount
.LminimumSwapstail:
    testl %r8d, %r8d
    jz .LminimumSwapszero
    movl %esi, %eax
    subl %r8d, %eax  # 尾部起点
    xorl %r9d, %r9d  # 交换次数
    movl %eax, %ecx
.LminimumSwapsscan:
    cmpl %esi, %ecx
    jge .LminimumSwapsdone
    movl (%rdi,%rcx,4), %edx
    testl %edx, %edx
    jz .LminimumSwapsnext
    incl %r9d
.LminimumSwapsnext:
    incl %ecx
    jmp .LminimumSwapsscan
.LminimumSwapsdone:
    movl %r9d, %eax
    ret
.LminimumSwapszero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

