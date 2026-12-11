# LeetCode 2765. Longest Alternating Subarray
# int alternatingSubarray(int *nums, int numsSize)
# 枚举左端点，向右扩展时要求相邻差依次为 +1, -1, +1, ...
# 长度必须大于 1，若不存在则返回 -1。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  alternatingSubarray
    .type   alternatingSubarray, @function
alternatingSubarray:
    movl    $-1, %eax               # 最长长度
    xorl    %ecx, %ecx              # 左端点

.Las_outer:
    leal    -1(%rsi), %edx
    cmpl    %edx, %ecx
    jge     .Las_done
    movl    %ecx, %r8d              # j
    movl    $1, %r9d                # 当前长度
    movl    $1, %r10d               # 期望的差值

.Las_inner:
    leal    1(%r8), %edx
    cmpl    %esi, %edx
    jge     .Las_check
    movl    (%rdi,%rdx,4), %r11d
    subl    (%rdi,%r8,4), %r11d
    cmpl    %r10d, %r11d
    jne     .Las_check
    incl    %r9d
    negl    %r10d
    incl    %r8d
    jmp     .Las_inner

.Las_check:
    cmpl    $1, %r9d
    jle     .Las_next
    cmpl    %eax, %r9d
    jle     .Las_next
    movl    %r9d, %eax
.Las_next:
    incl    %ecx
    jmp     .Las_outer

.Las_done:
    ret
    .size   alternatingSubarray, .-alternatingSubarray

    .section .note.GNU-stack,"",@progbits