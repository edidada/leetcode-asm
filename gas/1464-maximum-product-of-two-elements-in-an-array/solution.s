# LeetCode 1464. Maximum Product of Two Elements in an Array
# int maxProduct(int *nums, int numsSize)
# 找出数组中最大的两个数 a、b，答案 = (a - 1) * (b - 1)。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maxProduct
    .type   maxProduct, @function
maxProduct:
    movl    $-1, %r8d               # largest
    movl    $-1, %r9d               # second largest
    xorl    %ecx, %ecx

.Lmp_loop:
    cmpl    %esi, %ecx
    jge     .Lmp_done
    movl    (%rdi,%rcx,4), %eax
    cmpl    %r8d, %eax
    jle     .Lmp_try_second
    movl    %r8d, %r9d
    movl    %eax, %r8d
    jmp     .Lmp_next
.Lmp_try_second:
    cmpl    %r9d, %eax
    jle     .Lmp_next
    movl    %eax, %r9d
.Lmp_next:
    incl    %ecx
    jmp     .Lmp_loop

.Lmp_done:
    decl    %r8d
    decl    %r9d
    movl    %r8d, %eax
    imull   %r9d, %eax
    ret
    .size   maxProduct, .-maxProduct

    .section .note.GNU-stack,"",@progbits