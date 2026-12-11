# LeetCode 2717. Semi-Ordered Permutation
# int semiOrderedPermutation(int *nums, int numsSize)
# 找到 1 和 n 的位置。若 1 在 n 左侧，需要移动次数为 pos1 + (n-1-posn)；
# 否则两者交换时会少一次。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  semiOrderedPermutation
    .type   semiOrderedPermutation, @function
semiOrderedPermutation:
    cmpl    $1, %esi
    jle     .Lsop_zero
    xorl    %r8d, %r8d              # pos of 1
    xorl    %r9d, %r9d              # pos of n
    xorl    %ecx, %ecx
.Lsop_loop:
    cmpl    %esi, %ecx
    jge     .Lsop_compute
    movl    (%rdi,%rcx,4), %eax
    cmpl    $1, %eax
    jne     .Lsop_not_one
    movl    %ecx, %r8d
.Lsop_not_one:
    cmpl    %esi, %eax
    jne     .Lsop_next
    movl    %ecx, %r9d
.Lsop_next:
    incl    %ecx
    jmp     .Lsop_loop
.Lsop_compute:
    movl    %esi, %eax
    decl    %eax
    subl    %r9d, %eax              # n-1-posn
    addl    %r8d, %eax              # + pos1
    cmpl    %r9d, %r8d
    jl      .Lsop_done
    decl    %eax
.Lsop_done:
    ret

.Lsop_zero:
    xorl    %eax, %eax
    ret
    .size   semiOrderedPermutation, .-semiOrderedPermutation

    .section .note.GNU-stack,"",@progbits