# LeetCode 771. Jewels and Stones
# int numJewelsInStones(char *jewels, char *stones)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = jewels, rsi = stones, 返回值 eax
# 对每个石头字符扫描 jewels 判断是否为宝石

    .text
    .globl  numJewelsInStones
    .type   numJewelsInStones, @function
numJewelsInStones:
    xorl    %eax, %eax
.Lnjs_outer:
    movb    (%rsi), %dl
    testb   %dl, %dl
    jz      .Lnjs_done
    movq    %rdi, %rcx
.Lnjs_inner:
    movb    (%rcx), %r8b
    testb   %r8b, %r8b
    jz      .Lnjs_next_stone
    cmpb    %r8b, %dl
    je      .Lnjs_count
    incq    %rcx
    jmp     .Lnjs_inner
.Lnjs_count:
    incl    %eax
.Lnjs_next_stone:
    incq    %rsi
    jmp     .Lnjs_outer
.Lnjs_done:
    ret
    .size   numJewelsInStones, .-numJewelsInStones

    .section .note.GNU-stack,"",@progbits
