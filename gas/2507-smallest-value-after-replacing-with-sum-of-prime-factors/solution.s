# LeetCode 2507. Smallest Value After Replacing With Sum of Prime Factors
# int smallestValue(int n)
# 反复把 n 替换为它的质因数之和（按重数计），直到替换前后相等。
# 不动点只可能是质数或 4。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  smallestValue
    .type   smallestValue, @function
smallestValue:
    movl    %edi, %r10d             # current value

.Lsv_outer:
    movl    %r10d, %r8d             # x
    xorl    %r9d, %r9d              # factor sum
    movl    $2, %ecx                # divisor
.Lsv_factor:
    movl    %ecx, %edx
    imull   %ecx, %edx
    cmpl    %r8d, %edx
    jg      .Lsv_remainder
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Lsv_next_divisor
    movl    %eax, %r8d
    addl    %ecx, %r9d
    jmp     .Lsv_factor
.Lsv_next_divisor:
    incl    %ecx
    jmp     .Lsv_factor
.Lsv_remainder:
    cmpl    $1, %r8d
    jle     .Lsv_have_sum
    addl    %r8d, %r9d
.Lsv_have_sum:
    cmpl    %r10d, %r9d
    je      .Lsv_done
    movl    %r9d, %r10d
    jmp     .Lsv_outer

.Lsv_done:
    movl    %r10d, %eax
    ret
    .size   smallestValue, .-smallestValue

    .section .note.GNU-stack,"",@progbits