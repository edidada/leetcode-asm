# LeetCode 2149. Rearrange Array Elements by Sign
# int *rearrangeArray(int *nums, int numsSize, int *returnSize)
# 正数放到偶数下标，负数放到奇数下标，保持各自相对顺序。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  rearrangeArray
    .type   rearrangeArray, @function
rearrangeArray:
    leaq    rearrange_buffer(%rip), %r8
    movl    %esi, (%rdx)            # *returnSize = numsSize
    xorl    %r9d, %r9d              # 正数写入位置 0, 2, 4, ...
    movl    $1, %r10d               # 负数写入位置 1, 3, 5, ...
    xorl    %r11d, %r11d            # 遍历下标

.Lra_loop:
    cmpl    %esi, %r11d
    jge     .Lra_done
    movl    (%rdi,%r11,4), %eax
    testl   %eax, %eax
    js      .Lra_negative
    movl    %eax, (%r8,%r9,4)
    addl    $2, %r9d
    jmp     .Lra_next
.Lra_negative:
    movl    %eax, (%r8,%r10,4)
    addl    $2, %r10d
.Lra_next:
    incl    %r11d
    jmp     .Lra_loop

.Lra_done:
    movq    %r8, %rax
    ret
    .size   rearrangeArray, .-rearrangeArray

    .bss
    .align  4
rearrange_buffer:
    .zero   800000

    .section .note.GNU-stack,"",@progbits