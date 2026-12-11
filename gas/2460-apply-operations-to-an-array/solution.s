# LeetCode 2460. Apply Operations to an Array
# int *applyOperations(int *nums, int numsSize, int *returnSize)
# 第一遍：若相邻元素相等，前一个翻倍、后一个置 0。
# 第二遍：原地收紧，把所有非零元素移到前面，返回新长度。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  applyOperations
    .type   applyOperations, @function
applyOperations:
    movq    %rdi, %r8
    xorl    %ecx, %ecx

.Lao_op_loop:
    leal    1(%rcx), %eax
    cmpl    %esi, %eax
    jge     .Lao_compact
    movl    (%r8,%rcx,4), %r9d
    cmpl    4(%r8,%rcx,4), %r9d
    jne     .Lao_op_next
    addl    %r9d, %r9d
    movl    %r9d, (%r8,%rcx,4)
    movl    $0, 4(%r8,%rcx,4)
.Lao_op_next:
    incl    %ecx
    jmp     .Lao_op_loop

.Lao_compact:
    xorl    %ecx, %ecx              # read index
    xorl    %eax, %eax              # write index
.Lao_compact_loop:
    cmpl    %esi, %ecx
    jge     .Lao_done
    movl    (%r8,%rcx,4), %r9d
    testl   %r9d, %r9d
    jz      .Lao_skip
    movl    %r9d, (%r8,%rax,4)
    incl    %eax
.Lao_skip:
    incl    %ecx
    jmp     .Lao_compact_loop

.Lao_done:
    movl    %eax, %ecx
.Lao_zero_tail:
    cmpl    %esi, %ecx
    jge     .Lao_finish
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lao_zero_tail

.Lao_finish:
    movl    %esi, (%rdx)
    movq    %r8, %rax
    ret
    .size   applyOperations, .-applyOperations

    .section .note.GNU-stack,"",@progbits