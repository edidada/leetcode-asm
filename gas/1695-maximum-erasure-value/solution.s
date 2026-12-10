# LeetCode 1695. Maximum Erasure Value
# int maximumUniqueSubarray(int *nums, int numsSize)
# 滑动窗口 + 最后出现位置。窗口内始终没有重复元素，用 last 数组记录每个
# 数值上一次出现的下标，右端扩张时若重复则移动左端。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maximumUniqueSubarray
    .type   maximumUniqueSubarray, @function
maximumUniqueSubarray:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movq    %rdi, %r12              # nums
    movl    %esi, %r13d             # numsSize
    leaq    last_position(%rip), %r8

    # 清空 last 数组（存储下标 + 1）
    xorl    %eax, %eax
    movq    %r8, %rdi
    movl    $10001, %ecx
    cld
    rep stosl

    xorl    %ebx, %ebx              # best
    xorl    %r9d, %r9d              # left
    xorl    %r10d, %r10d            # right
    xorl    %r11d, %r11d            # 当前窗口和

.Lmu_loop:
    cmpl    %r13d, %r10d
    jge     .Lmu_done

    movl    (%r12,%r10,4), %ecx     # v
    movl    (%r8,%rcx,4), %edx      # last[v] + 1
    testl   %edx, %edx
    je      .Lmu_no_duplicate
    decl    %edx
    cmpl    %r9d, %edx
    jl      .Lmu_no_duplicate

.Lmu_shrink:
    cmpl    %edx, %r9d
    jg      .Lmu_no_duplicate
    movl    (%r12,%r9,4), %esi
    subl    %esi, %r11d
    incl    %r9d
    jmp     .Lmu_shrink

.Lmu_no_duplicate:
    movl    %r10d, %eax
    incl    %eax
    movl    %eax, (%r8,%rcx,4)      # 记录最新位置 + 1
    addl    %ecx, %r11d             # 窗口和加上 v

    cmpl    %ebx, %r11d
    jle     .Lmu_next
    movl    %r11d, %ebx

.Lmu_next:
    incl    %r10d
    jmp     .Lmu_loop

.Lmu_done:
    movl    %ebx, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maximumUniqueSubarray, .-maximumUniqueSubarray

    .bss
    .align  4
last_position:
    .zero   40004

    .section .note.GNU-stack,"",@progbits