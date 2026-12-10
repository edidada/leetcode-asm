# LeetCode 172. Factorial Trailing Zeroes
# int trailingZeroes(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 尾零个数 = n/5 + n/25 + n/125 + ...

    .text
    .globl  trailingZeroes
    .type   trailingZeroes, @function
trailingZeroes:
    xorl    %r10d, %r10d            # 累加器
    movl    %edi, %eax
.Ltz_loop:
    cmpl    $0, %eax
    jle     .Ltz_done
    xorl    %edx, %edx
    movl    $5, %ecx
    divl    %ecx                    # eax = n / 5
    addl    %eax, %r10d
    jmp     .Ltz_loop
.Ltz_done:
    movl    %r10d, %eax
    ret
    .size   trailingZeroes, .-trailingZeroes

    .section .note.GNU-stack,"",@progbits