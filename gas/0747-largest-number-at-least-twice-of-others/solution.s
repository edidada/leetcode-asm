# LeetCode 747. Largest Number At Least Twice of Others
# int dominantIndex(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 维护最大值、次大值与最大值下标

    .text
    .globl  dominantIndex
    .type   dominantIndex, @function
dominantIndex:
    movl    (%rdi), %eax            # largest
    movl    $-1, %edx               # second largest
    xorl    %r8d, %r8d              # largest 下标
    movl    $1, %r9d
.Ldi_loop:
    cmpl    %esi, %r9d
    jge     .Ldi_check
    movl    (%rdi,%r9,4), %r10d
    cmpl    %eax, %r10d
    jle     .Ldi_not_largest
    movl    %eax, %edx
    movl    %r10d, %eax
    movl    %r9d, %r8d
    jmp     .Ldi_next
.Ldi_not_largest:
    cmpl    %edx, %r10d
    cmovg   %r10d, %edx
.Ldi_next:
    incl    %r9d
    jmp     .Ldi_loop
.Ldi_check:
    cmpl    $1, %esi
    je      .Ldi_return_index
    leal    (%rdx,%rdx), %r10d
    cmpl    %r10d, %eax
    jge     .Ldi_return_index
    movl    $-1, %eax
    ret
.Ldi_return_index:
    movl    %r8d, %eax
    ret
    .size   dominantIndex, .-dominantIndex

    .section .note.GNU-stack,"",@progbits