# LeetCode 1929. Concatenation of Array
# int *getConcatenation(int *nums, int numsSize, int *returnSize)
# result[i] = result[i + n] = nums[i]。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = returnSize

    .text
    .globl  getConcatenation
    .type   getConcatenation, @function
getConcatenation:
    leaq    concat_buffer(%rip), %r8
    movl    %esi, %eax
    addl    %eax, %eax
    movl    %eax, (%rdx)            # returnSize = 2 * n
    xorl    %ecx, %ecx

.Lgc_loop:
    cmpl    %esi, %ecx
    jge     .Lgc_done
    movl    (%rdi,%rcx,4), %r9d
    movl    %r9d, (%r8,%rcx,4)
    leal    (%rsi,%rcx), %r10d
    movl    %r9d, (%r8,%r10,4)
    incl    %ecx
    jmp     .Lgc_loop

.Lgc_done:
    movq    %r8, %rax
    ret
    .size   getConcatenation, .-getConcatenation

    .bss
    .align  4
concat_buffer:
    .zero   8000

    .section .note.GNU-stack,"",@progbits