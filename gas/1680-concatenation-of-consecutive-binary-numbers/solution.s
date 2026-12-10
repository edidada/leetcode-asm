# LeetCode 1680. Concatenation of Consecutive Binary Numbers
# int concatenatedBinary(int n)
# 依次把 1..n 的二进制表示拼接到结果后面。
# 用 bsr 求当前数字的位长，结果左移该位长后加上当前数字，并取模 1e9+7。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  concatenatedBinary
    .type   concatenatedBinary, @function
concatenatedBinary:
    movl    %edi, %r8d              # n
    movl    $1000000007, %r9d       # MOD
    xorl    %r10d, %r10d            # result
    movl    $1, %r11d               # i = 1

.Lcb_loop:
    cmpl    %r8d, %r11d
    jg      .Lcb_done
    bsrl    %r11d, %eax
    movl    %eax, %ecx
    incl    %ecx                    # 位长
    shlq    %cl, %r10
    addq    %r11, %r10

    movq    %r10, %rax
    xorl    %edx, %edx
    divq    %r9
    movq    %rdx, %r10              # result %= MOD

    incl    %r11d
    jmp     .Lcb_loop

.Lcb_done:
    movl    %r10d, %eax
    ret
    .size   concatenatedBinary, .-concatenatedBinary

    .section .note.GNU-stack,"",@progbits