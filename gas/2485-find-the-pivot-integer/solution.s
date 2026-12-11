# LeetCode 2485. Find the Pivot Integer
# int pivotInteger(int n)
# 需要 1 + 2 + ... + x == x + ... + n，即 x*x == n(n+1)/2。
# 枚举 x，找到平方等于总和的值；不存在则返回 -1。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  pivotInteger
    .type   pivotInteger, @function
pivotInteger:
    movl    %edi, %ecx
    leal    1(%rdi), %eax
    imull   %ecx, %eax              # n * (n + 1)
    sarl    $1, %eax                # total = n(n+1)/2
    movl    %eax, %r8d

    movl    $1, %ecx
.Lpi_loop:
    cmpl    %edi, %ecx
    jg      .Lpi_none
    movl    %ecx, %eax
    imull   %ecx, %eax
    cmpl    %r8d, %eax
    je      .Lpi_found
    jg      .Lpi_none
    incl    %ecx
    jmp     .Lpi_loop

.Lpi_found:
    movl    %ecx, %eax
    ret

.Lpi_none:
    movl    $-1, %eax
    ret
    .size   pivotInteger, .-pivotInteger

    .section .note.GNU-stack,"",@progbits