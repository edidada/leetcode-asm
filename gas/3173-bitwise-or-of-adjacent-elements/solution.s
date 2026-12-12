# LeetCode 3173. Bitwise OR of Adjacent Elements
# int *orArray(int *nums, int numsSize, int *returnSize)
# 结果数组长度为 n-1，res[i] = nums[i] | nums[i+1]。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  orArray
    .type   orArray, @function
orArray:
    leaq    oa_res(%rip), %r8
    xorl    %ecx, %ecx
    cmpl    $1, %esi
    jle     .Loa_store_size
    movl    %esi, %ecx
    decl    %ecx
.Loa_store_size:
    movl    %ecx, (%rdx)
    testl   %ecx, %ecx
    jle     .Loa_done
    xorl    %r9d, %r9d
.Loa_loop:
    movl    (%rdi,%r9,4), %eax
    orl     4(%rdi,%r9,4), %eax
    movl    %eax, (%r8,%r9,4)
    incl    %r9d
    cmpl    %ecx, %r9d
    jl      .Loa_loop
.Loa_done:
    movq    %r8, %rax
    ret
    .size   orArray, .-orArray

    .bss
    .align  4
oa_res:
    .zero   400020

    .section .note.GNU-stack,"",@progbits