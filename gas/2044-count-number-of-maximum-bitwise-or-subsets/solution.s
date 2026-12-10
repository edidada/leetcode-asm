# LeetCode 2044. Count Number of Maximum Bitwise-OR Subsets
# int countMaxOrSubsets(int *nums, int numsSize)
# 先求出所有元素或起来得到的最大 OR，再枚举全部非空子集统计达到该值的个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  countMaxOrSubsets
    .type   countMaxOrSubsets, @function
countMaxOrSubsets:
    xorl    %r8d, %r8d              # maximum OR
    xorl    %ecx, %ecx
.Lco_and_loop:
    cmpl    %esi, %ecx
    jge     .Lco_or_done
    orl     (%rdi,%rcx,4), %r8d
    incl    %ecx
    jmp     .Lco_and_loop
.Lco_or_done:
    movl    $1, %r11d
    movl    %esi, %ecx
    shll    %cl, %r11d              # 1 << n
    xorl    %r9d, %r9d              # answer
    xorl    %r10d, %r10d            # mask

.Lco_mask_loop:
    incl    %r10d
    cmpl    %r11d, %r10d
    jge     .Lco_done
    xorl    %eax, %eax              # subset OR
    xorl    %ecx, %ecx
.Lco_bit_loop:
    cmpl    %esi, %ecx
    jge     .Lco_check
    btl     %ecx, %r10d
    jnc     .Lco_bit_next
    orl     (%rdi,%rcx,4), %eax
.Lco_bit_next:
    incl    %ecx
    jmp     .Lco_bit_loop
.Lco_check:
    cmpl    %r8d, %eax
    jne     .Lco_mask_loop
    incl    %r9d
    jmp     .Lco_mask_loop

.Lco_done:
    movl    %r9d, %eax
    ret
    .size   countMaxOrSubsets, .-countMaxOrSubsets

    .section .note.GNU-stack,"",@progbits