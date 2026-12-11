# LeetCode 2351. First Letter to Appear Twice
# char repeatedCharacter(char *s)
# 统计每个字母出现次数，第一个计数达到 2 的字母即为答案。
#
# System V AMD64 ABI: rdi = s, 返回值 al/eax

    .text
    .globl  repeatedCharacter
    .type   repeatedCharacter, @function
repeatedCharacter:
    leaq    repeated_counts(%rip), %r8
    xorl    %ecx, %ecx
.Lrc_zero:
    cmpl    $26, %ecx
    jge     .Lrc_scan
    movb    $0, (%r8,%rcx)
    incl    %ecx
    jmp     .Lrc_zero

.Lrc_scan:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Lrc_not_found
    subl    $97, %eax               # 'a'
    incb    (%r8,%rax)
    cmpb    $2, (%r8,%rax)
    je      .Lrc_found
    incq    %rdi
    jmp     .Lrc_scan

.Lrc_found:
    addl    $97, %eax               # 'a'
    ret

.Lrc_not_found:
    xorl    %eax, %eax
    ret
    .size   repeatedCharacter, .-repeatedCharacter

    .bss
repeated_counts:
    .zero   26

    .section .note.GNU-stack,"",@progbits