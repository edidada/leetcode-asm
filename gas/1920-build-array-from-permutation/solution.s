# LeetCode 1920. Build Array from Permutation
# int *buildArray(int *nums, int numsSize, int *returnSize)
# result[i] = nums[nums[i]]。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  buildArray
    .type   buildArray, @function
buildArray:
    leaq    build_array_buffer(%rip), %r8
    movl    %esi, (%rdx)
    xorl    %ecx, %ecx

.Lba_loop:
    cmpl    %esi, %ecx
    jge     .Lba_done
    movl    (%rdi,%rcx,4), %eax
    movl    (%rdi,%rax,4), %r9d
    movl    %r9d, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lba_loop

.Lba_done:
    movq    %r8, %rax
    ret
    .size   buildArray, .-buildArray

    .bss
    .align  4
build_array_buffer:
    .zero   4000

    .section .note.GNU-stack,"",@progbits