# LeetCode 434. Number of Segments in a String
# int countSegments(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 eax
# 统计从空格进入非空格区域的次数

    .text
    .globl  countSegments
    .type   countSegments, @function
countSegments:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lcs2_loop:
    movb    (%rdi,%rcx), %r8b
    testb   %r8b, %r8b
    jz      .Lcs2_done
    cmpb    $32, %r8b               # ' '
    je      .Lcs2_next
    testl   %ecx, %ecx
    jz      .Lcs2_count             # 首字符即为段首
    cmpb    $32, -1(%rdi,%rcx)
    jne     .Lcs2_next
.Lcs2_count:
    incl    %eax
.Lcs2_next:
    incl    %ecx
    jmp     .Lcs2_loop
.Lcs2_done:
    ret
    .size   countSegments, .-countSegments

    .section .note.GNU-stack,"",@progbits