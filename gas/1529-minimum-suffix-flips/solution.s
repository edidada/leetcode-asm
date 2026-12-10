# LeetCode 1529. Minimum Suffix Flips
# int minFlips(char *target)
# 从左到右扫描，只要目标位与当前实际位不同就翻转一次后缀；统计翻转次数。
#
# System V AMD64 ABI: rdi = target

    .text
    .globl  minFlips
    .type   minFlips, @function
minFlips:
    xorl    %eax, %eax              # 翻转次数
    xorl    %ecx, %ecx              # 下标
    movb    $48, %dl                # 当前实际位 '0'
.Lmf_loop:
    movb    (%rdi,%rcx), %r8b
    testb   %r8b, %r8b
    jz      .Lmf_done
    cmpb    %dl, %r8b
    je      .Lmf_next
    incl    %eax
    movb    %r8b, %dl
.Lmf_next:
    incl    %ecx
    jmp     .Lmf_loop

.Lmf_done:
    ret
    .size   minFlips, .-minFlips

    .section .note.GNU-stack,"",@progbits