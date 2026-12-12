# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2856. Minimum Array Length After Pair Removals
    # int minLengthAfterRemovals(int* nums, int numsSize)
    #
    # 输入已升序。设出现次数最多的值有 mx 个：
    # mx > n-mx 时剩下 mx-(n-mx)，否则剩下 n 的奇偶性。
    .text
    .globl minLengthAfterRemovals
minLengthAfterRemovals:
    xorl %r8d, %r8d  # 当前段长
    xorl %r9d, %r9d  # 最大段长
    movl $0, %ecx
.LminLengthAfterRemovalsl:
    cmpl %esi, %ecx
    jge .LminLengthAfterRemovalsld
    testl %ecx, %ecx
    jz .LminLengthAfterRemovalsfirst
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %edx
    cmpl -4(%rdi,%rax,4), %edx
    je .LminLengthAfterRemovalssame
    movl $1, %r8d
    jmp .LminLengthAfterRemovalscm
.LminLengthAfterRemovalssame:
    incl %r8d
    jmp .LminLengthAfterRemovalscm
.LminLengthAfterRemovalsfirst:
    movl $1, %r8d
.LminLengthAfterRemovalscm:
    cmpl %r9d, %r8d
    jle .LminLengthAfterRemovalsnx
    movl %r8d, %r9d
.LminLengthAfterRemovalsnx:
    incl %ecx
    jmp .LminLengthAfterRemovalsl
.LminLengthAfterRemovalsld:
    movl %esi, %eax
    subl %r9d, %eax  # 其余元素个数
    cmpl %eax, %r9d
    jle .LminLengthAfterRemovalseven
    movl %r9d, %edx
    subl %eax, %edx
    movl %edx, %eax
    ret
.LminLengthAfterRemovalseven:
    movl %esi, %eax
    andl $1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

