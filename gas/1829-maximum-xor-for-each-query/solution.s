# LeetCode 1829. Maximum XOR for Each Query
# int *getMaximumXor(int *nums, int numsSize, int maximumBit, int *returnSize)
# 先求全部元素的异或和 total。第 i 个答案要使 total 异或 x 最大且 x 小于 2^maximumBit，
# 取 x = total ^ (2^maximumBit - 1)，然后从 total 中移除 nums 末尾元素。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = maximumBit, rcx = returnSize

    .text
    .globl  getMaximumXor
    .type   getMaximumXor, @function
getMaximumXor:
    movl    %esi, (%rcx)
    xorl    %eax, %eax              # total xor
    xorl    %r8d, %r8d
.Lmx_sum:
    cmpl    %esi, %r8d
    jge     .Lmx_sum_done
    xorl    (%rdi,%r8,4), %eax
    incl    %r8d
    jmp     .Lmx_sum
.Lmx_sum_done:
    movl    %edx, %ecx
    movl    $1, %r9d
    shll    %cl, %r9d
    decl    %r9d                    # mask = 2^maximumBit - 1
    leaq    maxxor_ans(%rip), %r10
    xorl    %r8d, %r8d
.Lmx_loop:
    cmpl    %esi, %r8d
    jge     .Lmx_done
    movl    %eax, %ecx
    xorl    %r9d, %ecx
    movl    %ecx, (%r10,%r8,4)
    movl    %esi, %ecx
    subl    %r8d, %ecx
    decl    %ecx
    xorl    (%rdi,%rcx,4), %eax     # 移除末尾元素
    incl    %r8d
    jmp     .Lmx_loop
.Lmx_done:
    movq    %r10, %rax
    ret
    .size   getMaximumXor, .-getMaximumXor

    .bss
    .align  4
maxxor_ans:
    .zero   400000

    .section .note.GNU-stack,"",@progbits