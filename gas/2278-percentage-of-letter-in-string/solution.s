# LeetCode 2278. Percentage of Letter in String
# int percentageLetter(char *s, char letter)
# 统计 letter 出现的次数和字符串长度，返回 count * 100 / len。
#
# System V AMD64 ABI: rdi = s, esi = letter, 返回值 eax

    .text
    .globl  percentageLetter
    .type   percentageLetter, @function
percentageLetter:
    xorl    %eax, %eax              # 出现次数
    xorl    %ecx, %ecx              # 长度

.Lpl_loop:
    movzbl  (%rdi,%rcx), %edx
    testb   %dl, %dl
    jz      .Lpl_done
    cmpb    %sil, %dl
    jne     .Lpl_next
    incl    %eax
.Lpl_next:
    incl    %ecx
    jmp     .Lpl_loop

.Lpl_done:
    testl   %ecx, %ecx
    jz      .Lpl_zero
    imull   $100, %eax
    xorl    %edx, %edx
    divl    %ecx                    # 无符号除法，向下取整
    ret
.Lpl_zero:
    xorl    %eax, %eax
    ret
    .size   percentageLetter, .-percentageLetter

    .section .note.GNU-stack,"",@progbits