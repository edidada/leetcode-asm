# LeetCode 977. Squares of a Sorted Array
# int *sortedSquares(int *nums, int numsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, rdx = returnSize
# 输入已排序，平方后最大值必在两端：双指针从两端取较大者，从结果末尾向前填

    .text
    .globl  sortedSquares
    .type   sortedSquares, @function
sortedSquares:
    leaq    squares_buffer(%rip), %r8
    movl    %esi, (%rdx)
    xorl    %r9d, %r9d              # left
    leal    -1(%rsi), %r10d         # right
    movl    %r10d, %r11d            # 写入位置
.Lsq2_loop:
    cmpl    %r10d, %r9d
    jg      .Lsq2_done
    movl    (%rdi,%r9,4), %eax
    imull   %eax, %eax
    movl    (%rdi,%r10,4), %ecx
    imull   %ecx, %ecx
    cmpl    %ecx, %eax
    jle     .Lsq2_take_right
    movl    %eax, (%r8,%r11,4)
    incl    %r9d
    jmp     .Lsq2_next
.Lsq2_take_right:
    movl    %ecx, (%r8,%r11,4)
    decl    %r10d
.Lsq2_next:
    decl    %r11d
    jmp     .Lsq2_loop
.Lsq2_done:
    movq    %r8, %rax
    ret
    .size   sortedSquares, .-sortedSquares

    .bss
    .align  4
squares_buffer:
    .zero   40000

    .section .note.GNU-stack,"",@progbits