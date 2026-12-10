# LeetCode 1470. Shuffle the Array
# int *shuffle(int *nums, int numsSize, int n, int *returnSize)
# 把数组前半段和后半段交错排列：result[2i] = nums[i]，
# result[2i+1] = nums[n+i]。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = n,
#                     rcx = returnSize

    .text
    .globl  shuffle
    .type   shuffle, @function
shuffle:
    leaq    shuffle_buffer(%rip), %r8
    movl    %esi, (%rcx)            # returnSize = numsSize
    xorl    %r9d, %r9d              # i

.Lsh_loop:
    cmpl    %edx, %r9d
    jge     .Lsh_done
    movl    (%rdi,%r9,4), %eax
    movl    %r9d, %r10d
    addl    %r10d, %r10d            # 2i
    movl    %eax, (%r8,%r10,4)
    movl    %r9d, %r11d
    addl    %edx, %r11d             # n + i
    movl    (%rdi,%r11,4), %eax
    incl    %r10d                   # 2i + 1
    movl    %eax, (%r8,%r10,4)
    incl    %r9d
    jmp     .Lsh_loop

.Lsh_done:
    movq    %r8, %rax
    ret
    .size   shuffle, .-shuffle

    .bss
    .align  4
shuffle_buffer:
    .zero   4000

    .section .note.GNU-stack,"",@progbits