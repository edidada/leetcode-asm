# LeetCode 167. Two Sum II - Input Array Is Sorted
# int *twoSum(int *numbers, int numbersSize, int target, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = numbers, esi = numbersSize, edx = target, rcx = returnSize
# 有序数组双指针，返回 1-based 下标

    .text
    .globl  twoSum
    .type   twoSum, @function
twoSum:
    movl    %edx, %r11d             # target
    leaq    ts2_result(%rip), %r8
    movl    $2, (%rcx)
    xorl    %eax, %eax              # lo
    movl    %esi, %r9d
    decl    %r9d                    # hi
.Lts2_loop:
    cmpl    %r9d, %eax
    jge     .Lts2_none
    movl    (%rdi,%rax,4), %edx
    movl    (%rdi,%r9,4), %r10d
    addl    %r10d, %edx
    cmpl    %r11d, %edx
    je      .Lts2_found
    jl      .Lts2_inc_lo
    decl    %r9d
    jmp     .Lts2_loop
.Lts2_inc_lo:
    incl    %eax
    jmp     .Lts2_loop
.Lts2_found:
    movl    %eax, %edx
    incl    %edx
    movl    %edx, (%r8)             # 结果 [0] = lo + 1
    movl    %r9d, %edx
    incl    %edx
    movl    %edx, 4(%r8)            # 结果 [1] = hi + 1
    movq    %r8, %rax
    ret
.Lts2_none:
    movl    $0, (%rcx)
    movq    %r8, %rax
    ret
    .size   twoSum, .-twoSum

    .bss
    .align  4
ts2_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits