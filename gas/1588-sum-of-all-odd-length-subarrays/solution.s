# LeetCode 1588. Sum of All Odd Length Subarrays
# int sumOddLengthSubarrays(int *arr, int arrSize)
# 枚举所有奇数长度窗口并累加窗口和，时间复杂度 O(n^2)。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, 返回值 eax

    .text
    .globl  sumOddLengthSubarrays
    .type   sumOddLengthSubarrays, @function
sumOddLengthSubarrays:
    xorl    %eax, %eax              # total = 0
    movl    $1, %r8d                # len = 1

.Lso_outer:
    cmpl    %esi, %r8d
    jg      .Lso_done
    movl    %esi, %r9d
    subl    %r8d, %r9d              # last start = n - len
    xorl    %ecx, %ecx              # start = 0

.Lso_inner:
    cmpl    %r9d, %ecx
    jg      .Lso_next_len
    xorl    %edx, %edx              # offset = 0
    xorl    %r10d, %r10d            # window sum = 0

.Lso_sum:
    cmpl    %r8d, %edx
    jge     .Lso_add
    movl    %ecx, %r11d
    addl    %edx, %r11d
    movl    (%rdi,%r11,4), %r11d
    addl    %r11d, %r10d
    incl    %edx
    jmp     .Lso_sum

.Lso_add:
    addl    %r10d, %eax
    incl    %ecx
    jmp     .Lso_inner

.Lso_next_len:
    addl    $2, %r8d
    jmp     .Lso_outer

.Lso_done:
    ret
    .size   sumOddLengthSubarrays, .-sumOddLengthSubarrays

    .section .note.GNU-stack,"",@progbits