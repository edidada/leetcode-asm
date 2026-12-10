# LeetCode 1790. Check if One String Swap Can Make Strings Equal
# bool areAlmostEqual(char *s1, char *s2)
# 记录不匹配位置。0 个不匹配直接成功；恰好 2 个时检查字符是否交叉相等。
#
# System V AMD64 ABI: rdi = s1, rsi = s2, 返回值 eax

    .text
    .globl  areAlmostEqual
    .type   areAlmostEqual, @function
areAlmostEqual:
    xorl    %eax, %eax              # mismatch count
    movl    $-1, %r8d               # first mismatch index
    movl    $-1, %r9d               # second mismatch index
    xorl    %ecx, %ecx              # i = 0

.Lae_scan:
    movb    (%rdi,%rcx), %dl
    movb    (%rsi,%rcx), %r10b
    cmpb    %r10b, %dl
    jne     .Lae_mismatch
    testb   %dl, %dl
    jz      .Lae_scan_done
    incl    %ecx
    jmp     .Lae_scan

.Lae_mismatch:
    testb   %dl, %dl
    jz      .Lae_false
    testb   %r10b, %r10b
    jz      .Lae_false
    incl    %eax
    cmpl    $1, %eax
    jne     .Lae_second
    movl    %ecx, %r8d
    jmp     .Lae_next

.Lae_second:
    cmpl    $2, %eax
    jne     .Lae_false
    movl    %ecx, %r9d

.Lae_next:
    incl    %ecx
    jmp     .Lae_scan

.Lae_scan_done:
    testl   %eax, %eax
    jz      .Lae_true
    cmpl    $2, %eax
    jne     .Lae_false
    movb    (%rdi,%r8), %dl
    cmpb    (%rsi,%r9), %dl
    jne     .Lae_false
    movb    (%rdi,%r9), %dl
    cmpb    (%rsi,%r8), %dl
    jne     .Lae_false

.Lae_true:
    movl    $1, %eax
    ret

.Lae_false:
    xorl    %eax, %eax
    ret
    .size   areAlmostEqual, .-areAlmostEqual

    .section .note.GNU-stack,"",@progbits