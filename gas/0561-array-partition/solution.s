# LeetCode 561. Array Partition
# int arrayPairSum(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 计数排序后取每对中较小的一个（排序后下标为偶数的元素）

    .text
    .globl  arrayPairSum
    .type   arrayPairSum, @function
arrayPairSum:
    leaq    partition_counts(%rip), %r8
    xorl    %ecx, %ecx
.Lap_zero:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $20001, %ecx
    jl      .Lap_zero
    xorl    %ecx, %ecx
.Lap_count:
    cmpl    %esi, %ecx
    jge     .Lap_sum_start
    movl    (%rdi,%rcx,4), %eax
    addl    $10000, %eax            # 平移到非负下标
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lap_count
.Lap_sum_start:
    xorl    %eax, %eax              # 总和
    xorl    %edx, %edx              # 配对开关
    xorl    %ecx, %ecx              # 值下标
.Lap_sum_loop:
    cmpl    $20001, %ecx
    jge     .Lap_done
    movl    (%r8,%rcx,4), %r9d
.Lap_repeat:
    testl   %r9d, %r9d
    jz      .Lap_next_value
    testl   %edx, %edx
    jnz     .Lap_skip_add
    leal    -10000(%rcx), %r10d
    addl    %r10d, %eax
.Lap_skip_add:
    xorl    $1, %edx
    decl    %r9d
    jmp     .Lap_repeat
.Lap_next_value:
    incl    %ecx
    jmp     .Lap_sum_loop
.Lap_done:
    ret
    .size   arrayPairSum, .-arrayPairSum

    .bss
    .align  4
partition_counts:
    .zero   80004

    .section .note.GNU-stack,"",@progbits