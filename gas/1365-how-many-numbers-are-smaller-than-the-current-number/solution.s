# LeetCode 1365. How Many Numbers Are Smaller Than the Current Number
# int *smallerNumbersThanCurrent(int *nums, int numsSize, int *returnSize)
# 对每个元素再次扫描数组，统计比它小的元素个数，结果写入静态缓冲区。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  smallerNumbersThanCurrent
    .type   smallerNumbersThanCurrent, @function
smallerNumbersThanCurrent:
    leaq    smaller_buffer(%rip), %r8
    movl    %esi, (%rdx)            # returnSize = numsSize
    xorl    %ecx, %ecx              # i

.Lsm_outer:
    cmpl    %esi, %ecx
    jge     .Lsm_done
    xorl    %r9d, %r9d              # smaller count
    xorl    %r10d, %r10d            # j

.Lsm_inner:
    cmpl    %esi, %r10d
    jge     .Lsm_store
    movl    (%rdi,%r10,4), %eax
    cmpl    (%rdi,%rcx,4), %eax
    jge     .Lsm_skip
    incl    %r9d
.Lsm_skip:
    incl    %r10d
    jmp     .Lsm_inner

.Lsm_store:
    movl    %r9d, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lsm_outer

.Lsm_done:
    movq    %r8, %rax
    ret
    .size   smallerNumbersThanCurrent, .-smallerNumbersThanCurrent

    .bss
    .align  4
smaller_buffer:
    .zero   2000

    .section .note.GNU-stack,"",@progbits