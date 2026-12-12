# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3676. Count Bowl Subarrays
    # int countBowlSubarrays(int *nums, int numsSize)
    # 固定左端后向右扩张，一旦中间最大值不小于左端值就不再可能成碗，可提前剪枝。
    #
    # System V AMD64 ABI
    .text
    .globl countBowlSubarrays
countBowlSubarrays:
    xorl %eax, %eax
    cmpl $3, %esi
    jl .LcountBowlSubarraysdone
    xorl %ecx, %ecx
.LcountBowlSubarraysleft:
    movl %esi, %edx
    subl $3, %edx
    cmpl %edx, %ecx
    jg .LcountBowlSubarraysdone
    movl 4(%rdi,%rcx,4), %r8d
    movl (%rdi,%rcx,4), %r9d
    movl %ecx, %edx
    addl $2, %edx
.LcountBowlSubarraysright:
    cmpl %esi, %edx
    jge .LcountBowlSubarraysnext_left
    cmpl %r9d, %r8d
    jge .LcountBowlSubarraysnext_left
    cmpl %r8d, (%rdi,%rdx,4)
    jle .LcountBowlSubarraysno_count
    incl %eax
.LcountBowlSubarraysno_count:
    movl (%rdi,%rdx,4), %r10d
    cmpl %r8d, %r10d
    jle .LcountBowlSubarraysright_next
    movl %r10d, %r8d
.LcountBowlSubarraysright_next:
    incl %edx
    jmp .LcountBowlSubarraysright
.LcountBowlSubarraysnext_left:
    incl %ecx
    jmp .LcountBowlSubarraysleft
.LcountBowlSubarraysdone:
    ret
    .section .note.GNU-stack,"",@progbits

