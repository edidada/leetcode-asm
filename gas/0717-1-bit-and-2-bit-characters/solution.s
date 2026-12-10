# LeetCode 717. 1-bit and 2-bit Characters
# bool isOneBitCharacter(int *bits, int bitsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = bits, esi = bitsSize, 返回值 al
# 从前往后按编码规则跳转，判断最后一位是否单独成为 1-bit 字符

    .text
    .globl  isOneBitCharacter
    .type   isOneBitCharacter, @function
isOneBitCharacter:
    xorl    %ecx, %ecx
.Lobc_loop:
    cmpl    %esi, %ecx
    jge     .Lobc_false
    leal    -1(%rsi), %edx
    cmpl    %edx, %ecx
    jne     .Lobc_not_last
    cmpl    $0, (%rdi,%rcx,4)
    sete    %al
    movzbl  %al, %eax
    ret
.Lobc_not_last:
    cmpl    $1, (%rdi,%rcx,4)
    je      .Lobc_two_bit
    incl    %ecx
    jmp     .Lobc_loop
.Lobc_two_bit:
    addl    $2, %ecx
    jmp     .Lobc_loop
.Lobc_false:
    xorl    %eax, %eax
    ret
    .size   isOneBitCharacter, .-isOneBitCharacter

    .section .note.GNU-stack,"",@progbits