# LeetCode 1221. Split a String in Balanced Strings
# int balancedStringSplit(char *s)
# 用 balance 记录 L 与 R 的数量差，每当 balance 回到 0 就切分一次。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  balancedStringSplit
    .type   balancedStringSplit, @function
balancedStringSplit:
    xorl    %eax, %eax              # balance
    xorl    %ecx, %ecx              # 结果
.Lbs_loop:
    movzbl  (%rdi), %edx
    testl   %edx, %edx
    jz      .Lbs_done
    cmpl    $76, %edx               # 'L'
    jne     .Lbs_is_r
    incl    %eax
    jmp     .Lbs_check
.Lbs_is_r:
    decl    %eax
.Lbs_check:
    testl   %eax, %eax
    jnz     .Lbs_next
    incl    %ecx
.Lbs_next:
    incq    %rdi
    jmp     .Lbs_loop
.Lbs_done:
    movl    %ecx, %eax
    ret
    .size   balancedStringSplit, .-balancedStringSplit

    .section .note.GNU-stack,"",@progbits