# LeetCode 2275. Largest Combination With Bitwise AND Greater Than Zero
# int largestCombination(int *candidates, int candidatesSize)
# 若一组数的按位与大于 0，则至少存在一个二进制位，
# 这组里所有数在该位上都为 1。因此枚举每个二进制位，
# 统计该位为 1 的数的个数，取最大值就是答案。
#
# System V AMD64 ABI: rdi = candidates, esi = candidatesSize, 返回值 eax

    .text
    .globl  largestCombination
    .type   largestCombination, @function
largestCombination:
    xorl    %eax, %eax              # best
    xorl    %r8d, %r8d              # bit
.Llc_bit_loop:
    cmpl    $31, %r8d
    jge     .Llc_done
    xorl    %ecx, %ecx              # count
    xorl    %edx, %edx              # i
.Llc_scan:
    cmpl    %esi, %edx
    jge     .Llc_check
    movl    (%rdi,%rdx,4), %r9d
    btl     %r8d, %r9d
    jnc     .Llc_next_one
    incl    %ecx
.Llc_next_one:
    incl    %edx
    jmp     .Llc_scan
.Llc_check:
    cmpl    %eax, %ecx
    jle     .Llc_next_bit
    movl    %ecx, %eax
.Llc_next_bit:
    incl    %r8d
    jmp     .Llc_bit_loop
.Llc_done:
    ret
    .size   largestCombination, .-largestCombination

    .section .note.GNU-stack,"",@progbits