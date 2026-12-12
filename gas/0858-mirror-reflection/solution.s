# LeetCode 858. Mirror Reflection
# int mirrorReflection(int p, int q)
#
# 先用 gcd 约分，再看 p/g 与 q/g 的奇偶：
# p 偶 -> 2；p 奇且 q 奇 -> 1；p 奇且 q 偶 -> 0。
#
# System V AMD64 ABI: edi = p, esi = q, 返回值 eax

    .text
    .globl  mirrorReflection
    .type   mirrorReflection, @function
mirrorReflection:
    movl    %edi, %r8d
    movl    %esi, %r9d
.Lmr_gcd:
    testl   %r9d, %r9d
    jz      .Lmr_gdone
    movl    %r8d, %eax
    xorl    %edx, %edx
    divl    %r9d
    movl    %r9d, %r8d
    movl    %edx, %r9d
    jmp     .Lmr_gcd
.Lmr_gdone:
    movl    %edi, %eax
    xorl    %edx, %edx
    divl    %r8d
    movl    %eax, %r10d             # p/g
    movl    %esi, %eax
    xorl    %edx, %edx
    divl    %r8d
    movl    %eax, %r11d             # q/g
    testl   $1, %r10d
    jz      .Lmr_two
    testl   $1, %r11d
    jz      .Lmr_zero
    movl    $1, %eax
    ret
.Lmr_two:
    movl    $2, %eax
    ret
.Lmr_zero:
    xorl    %eax, %eax
    ret
    .size   mirrorReflection, .-mirrorReflection

    .section .note.GNU-stack,"",@progbits