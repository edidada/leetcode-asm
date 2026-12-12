# LeetCode 788. Rotated Digits
# int rotatedDigits(int n)
#
# 逐个数检查十进制各位：出现 3/4/7 即无效；出现 2/5/6/9 才算「变成不同的数」。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  rotatedDigits
    .type   rotatedDigits, @function
rotatedDigits:
    xorl    %r8d, %r8d              # 计数
    movl    $1, %ecx
.Lrd_num:
    cmpl    %edi, %ecx
    jg      .Lrd_done
    movl    %ecx, %eax
    xorl    %r9d, %r9d              # 是否含 2/5/6/9
.Lrd_digit:
    xorl    %edx, %edx
    movl    $10, %r10d
    divl    %r10d
    # eax = 商，edx = 该位
    cmpl    $3, %edx
    je      .Lrd_bad
    cmpl    $4, %edx
    je      .Lrd_bad
    cmpl    $7, %edx
    je      .Lrd_bad
    cmpl    $2, %edx
    je      .Lrd_mark
    cmpl    $5, %edx
    je      .Lrd_mark
    cmpl    $6, %edx
    je      .Lrd_mark
    cmpl    $9, %edx
    jne     .Lrd_next_d
.Lrd_mark:
    movl    $1, %r9d
.Lrd_next_d:
    testl   %eax, %eax
    jnz     .Lrd_digit
    testl   %r9d, %r9d
    jz      .Lrd_skip
    incl    %r8d
.Lrd_skip:
    incl    %ecx
    jmp     .Lrd_num
.Lrd_bad:
    incl    %ecx
    jmp     .Lrd_num
.Lrd_done:
    movl    %r8d, %eax
    ret
    .size   rotatedDigits, .-rotatedDigits

    .section .note.GNU-stack,"",@progbits
