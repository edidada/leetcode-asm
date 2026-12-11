# LeetCode 2749. Minimum Operations to Make the Integer Zero
# int makeTheIntegerZero(int num1, int num2)
# 枚举操作次数 k，令 v = num1 - k * num2。
# v 能表示成恰好 k 个 2 的幂之和，当且仅当 popcount(v) <= k <= v。
#
# System V AMD64 ABI: edi = num1, esi = num2, 返回值 eax

    .text
    .globl  makeTheIntegerZero
    .type   makeTheIntegerZero, @function
makeTheIntegerZero:
    movslq  %edi, %r8               # num1
    movslq  %esi, %r9               # num2
    movl    $1, %ecx                # k

.Lmiz_loop:
    cmpl    $64, %ecx
    jg      .Lmiz_fail
    movslq  %ecx, %rax
    imulq   %r9, %rax
    movq    %r8, %r10
    subq    %rax, %r10              # v = num1 - k * num2
    js      .Lmiz_next              # v < 0
    movslq  %ecx, %rax
    cmpq    %rax, %r10
    jl      .Lmiz_next              # k > v

    # 计算 v 的 popcount
    movq    %r10, %r11
    xorl    %edx, %edx
.Lmiz_popcount:
    testq   %r11, %r11
    jz      .Lmiz_pc_done
    movq    %r11, %rax
    andl    $1, %eax
    addl    %eax, %edx
    shrq    $1, %r11
    jmp     .Lmiz_popcount
.Lmiz_pc_done:
    cmpl    %ecx, %edx
    jle     .Lmiz_found

.Lmiz_next:
    incl    %ecx
    jmp     .Lmiz_loop

.Lmiz_found:
    movl    %ecx, %eax
    ret
.Lmiz_fail:
    movl    $-1, %eax
    ret
    .size   makeTheIntegerZero, .-makeTheIntegerZero

    .section .note.GNU-stack,"",@progbits