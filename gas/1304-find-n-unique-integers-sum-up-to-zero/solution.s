# LeetCode 1304. Find N Unique Integers Sum up to Zero
# int *sumZero(int n, int *returnSize)
# 依次放入 1, -1, 2, -2, ...；若 n 为奇数，最后再补一个 0。
#
# System V AMD64 ABI: edi = n, rsi = returnSize

    .text
    .globl  sumZero
    .type   sumZero, @function
sumZero:
    leaq    sum_zero_buffer(%rip), %r8
    movl    %edi, (%rsi)            # returnSize = n

    movl    %edi, %ecx
    shrl    $1, %ecx                # 对数
    xorl    %eax, %eax              # 输出下标
    xorl    %edx, %edx              # k
.Lsz_loop:
    cmpl    %ecx, %edx
    jge     .Lsz_odd
    movl    %edx, %r9d
    incl    %r9d
    movl    %r9d, (%r8,%rax,4)
    negl    %r9d
    movl    %r9d, 4(%r8,%rax,4)
    addl    $2, %eax
    incl    %edx
    jmp     .Lsz_loop

.Lsz_odd:
    testl   $1, %edi
    jz      .Lsz_done
    movl    $0, (%r8,%rax,4)

.Lsz_done:
    movq    %r8, %rax
    ret
    .size   sumZero, .-sumZero

    .bss
    .align  4
sum_zero_buffer:
    .zero   4000

    .section .note.GNU-stack,"",@progbits