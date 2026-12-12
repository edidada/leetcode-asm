# LeetCode 3146. Permutation Difference between Two Strings
# int findPermutationDifference(char *s, char *t)
# 先记录 t 中每个字母的下标，再遍历 s，累加 |i - pos(s[i])|。
#
# System V AMD64 ABI: rdi = s, rsi = t, 返回值 eax

    .text
    .globl  findPermutationDifference
    .type   findPermutationDifference, @function
findPermutationDifference:
    leaq    perm_pos(%rip), %r8

    xorl    %ecx, %ecx
.Lpd_fill:
    movzbl  (%rsi,%rcx), %edx       # t[i]
    testl   %edx, %edx
    je      .Lpd_scan_init
    subl    $97, %edx               # 'a'
    movl    %ecx, (%r8,%rdx,4)      # pos[letter] = i
    incl    %ecx
    jmp     .Lpd_fill

.Lpd_scan_init:
    xorl    %eax, %eax              # sum = 0
    xorl    %ecx, %ecx              # i = 0
.Lpd_scan:
    movzbl  (%rdi,%rcx), %edx       # s[i]
    testl   %edx, %edx
    je      .Lpd_done
    subl    $97, %edx               # 'a'
    movl    (%r8,%rdx,4), %r9d      # pos in t
    subl    %ecx, %r9d              # pos - i
    movl    %r9d, %r10d
    sarl    $31, %r10d
    xorl    %r10d, %r9d
    subl    %r10d, %r9d             # |pos - i|
    addl    %r9d, %eax
    incl    %ecx
    jmp     .Lpd_scan

.Lpd_done:
    ret
    .size   findPermutationDifference, .-findPermutationDifference

    .bss
    .align  4
perm_pos:
    .zero   104

    .section .note.GNU-stack,"",@progbits