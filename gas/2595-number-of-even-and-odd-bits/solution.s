# LeetCode 2595. Number of Even and Odd Bits
# int *evenOddBit(int n, int *returnSize)
# 统计二进制中下标为偶数和奇数的置位个数，返回静态数组 [even, odd]。
#
# System V AMD64 ABI: edi = n, rsi = returnSize, 返回值 rax

    .text
    .globl  evenOddBit
    .type   evenOddBit, @function
evenOddBit:
    leaq    eob_result(%rip), %r8
    movl    $0, (%r8)
    movl    $0, 4(%r8)
    movl    $2, (%rsi)

    movl    %edi, %eax
    xorl    %ecx, %ecx              # 位下标
.Leb_loop:
    testl   %eax, %eax
    jz      .Leb_done
    movl    %eax, %edx
    andl    $1, %edx
    jz      .Leb_skip
    testl   $1, %ecx
    jnz     .Leb_odd
    incl    (%r8)
    jmp     .Leb_skip
.Leb_odd:
    incl    4(%r8)
.Leb_skip:
    shrl    $1, %eax
    incl    %ecx
    jmp     .Leb_loop

.Leb_done:
    movq    %r8, %rax
    ret
    .size   evenOddBit, .-evenOddBit

    .bss
    .align  4
eob_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits