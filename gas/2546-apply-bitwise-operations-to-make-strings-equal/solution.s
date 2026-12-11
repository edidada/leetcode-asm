# LeetCode 2546. Apply Bitwise Operations to Make Strings Equal
# bool makeStringsEqual(char *s, char *target)
# 若 s 与 target 都含 '1'，或者都不含 '1'（全为 '0'），则可变成相同；
# 只有一个串含 '1' 时无法完成转换。
#
# System V AMD64 ABI: rdi = s, rsi = target, 返回值 al

    .text
    .globl  makeStringsEqual
    .type   makeStringsEqual, @function
makeStringsEqual:
    xorl    %eax, %eax              # bit0: s 有 1, bit1: target 有 1
    xorl    %ecx, %ecx
.Lmse_loop:
    movzbl  (%rdi,%rcx), %edx
    testb   %dl, %dl
    jz      .Lmse_done
    cmpb    $49, %dl                # '1'
    jne     .Lmse_s_done
    orl     $1, %eax
.Lmse_s_done:
    movzbl  (%rsi,%rcx), %edx
    cmpb    $49, %dl
    jne     .Lmse_next
    orl     $2, %eax
.Lmse_next:
    incl    %ecx
    jmp     .Lmse_loop
.Lmse_done:
    cmpl    $1, %eax
    je      .Lmse_false
    cmpl    $2, %eax
    je      .Lmse_false
    movl    $1, %eax
    ret
.Lmse_false:
    xorl    %eax, %eax
    ret
    .size   makeStringsEqual, .-makeStringsEqual

    .section .note.GNU-stack,"",@progbits