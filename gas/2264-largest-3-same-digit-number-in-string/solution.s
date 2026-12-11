# LeetCode 2264. Largest 3-Same-Digit Number in String
# char *largestGoodInteger(char *num)
# 扫描所有长度为 3 的子串，记录三位相同且数字最大的那个。
#
# System V AMD64 ABI: rdi = num, 返回值 rax

    .text
    .globl  largestGoodInteger
    .type   largestGoodInteger, @function
largestGoodInteger:
    leaq    largest_triplet(%rip), %r8
    movb    $0, (%r8)               # 默认返回空字符串
    movl    $-1, %r9d               # 目前最大的相同数字
    xorl    %ecx, %ecx

.Llg_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Llg_finish
    movzbl  1(%rdi,%rcx), %edx
    testb   %dl, %dl
    jz      .Llg_finish
    movzbl  2(%rdi,%rcx), %r10d
    testb   %r10b, %r10b
    jz      .Llg_finish

    cmpb    %dl, %al
    jne     .Llg_next
    cmpb    %r10b, %al
    jne     .Llg_next

    subl    $48, %eax               # '0'
    cmpl    %r9d, %eax
    jle     .Llg_next
    movl    %eax, %r9d              # 找到更大的三位数
.Llg_next:
    incl    %ecx
    jmp     .Llg_loop

.Llg_finish:
    testl   %r9d, %r9d
    js      .Llg_empty
    addb    $48, %r9b               # '0'
    movb    %r9b, (%r8)
    movb    %r9b, 1(%r8)
    movb    %r9b, 2(%r8)
    movb    $0, 3(%r8)
    jmp     .Llg_ret
.Llg_empty:
    movb    $0, (%r8)
.Llg_ret:
    movq    %r8, %rax
    ret
    .size   largestGoodInteger, .-largestGoodInteger

    .bss
largest_triplet:
    .zero   4

    .section .note.GNU-stack,"",@progbits