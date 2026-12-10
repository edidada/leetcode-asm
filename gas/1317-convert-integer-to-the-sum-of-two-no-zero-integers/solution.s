# LeetCode 1317. Convert Integer to the Sum of Two No-Zero Integers
# int *getNoZeroIntegers(int n, int *returnSize)
# 从小到大枚举 A，检查 A 与 B = n - A 的十进制表示中都不含 0。
# 找到后写入静态的两元素缓冲区。
#
# System V AMD64 ABI: edi = n, rsi = returnSize

    .text
    .globl  getNoZeroIntegers
    .type   getNoZeroIntegers, @function
getNoZeroIntegers:
    movq    %rsi, %r10              # returnSize
    leaq    nozero_result(%rip), %r8
    movl    $1, %ecx                # A

.Lnz_try:
    movl    %ecx, %eax
    movl    $10, %r9d
.Lnz_check_a:
    testl   %eax, %eax
    jz      .Lnz_a_ok
    xorl    %edx, %edx
    divl    %r9d
    testl   %edx, %edx
    jz      .Lnz_next
    jmp     .Lnz_check_a

.Lnz_a_ok:
    movl    %edi, %eax
    subl    %ecx, %eax              # B
    movl    %eax, %r11d
.Lnz_check_b:
    testl   %eax, %eax
    jz      .Lnz_found
    xorl    %edx, %edx
    divl    %r9d
    testl   %edx, %edx
    jz      .Lnz_next
    jmp     .Lnz_check_b

.Lnz_found:
    movl    %ecx, (%r8)
    movl    %r11d, 4(%r8)
    movl    $2, (%r10)
    movq    %r8, %rax
    ret

.Lnz_next:
    incl    %ecx
    cmpl    %edi, %ecx
    jl      .Lnz_try

    # 题目保证有解，这里只是兜底
    movl    $1, (%r8)
    leal    -1(%rdi), %eax
    movl    %eax, 4(%r8)
    movl    $2, (%r10)
    movq    %r8, %rax
    ret
    .size   getNoZeroIntegers, .-getNoZeroIntegers

    .bss
    .align  4
nozero_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits