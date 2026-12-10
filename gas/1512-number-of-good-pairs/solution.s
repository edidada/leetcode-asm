# LeetCode 1512. Number of Good Pairs
# int numIdenticalPairs(int *nums, int numsSize)
# 枚举所有 i < j，统计 nums[i] == nums[j] 的数对。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  numIdenticalPairs
    .type   numIdenticalPairs, @function
numIdenticalPairs:
    xorl    %eax, %eax              # count
    xorl    %ecx, %ecx              # i

.Lnp_outer:
    cmpl    %esi, %ecx
    jge     .Lnp_done
    leal    1(%rcx), %edx           # j = i + 1
.Lnp_inner:
    cmpl    %esi, %edx
    jge     .Lnp_next
    movl    (%rdi,%rcx,4), %r8d
    cmpl    (%rdi,%rdx,4), %r8d
    jne     .Lnp_j_next
    incl    %eax
.Lnp_j_next:
    incl    %edx
    jmp     .Lnp_inner
.Lnp_next:
    incl    %ecx
    jmp     .Lnp_outer

.Lnp_done:
    ret
    .size   numIdenticalPairs, .-numIdenticalPairs

    .section .note.GNU-stack,"",@progbits