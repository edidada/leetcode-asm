# LeetCode 3120. Count the Number of Special Characters I
# int numberOfSpecialChars(char *word)
# 用两个 26 字节集合分别记录出现的小写、大写字母，
# 最后统计同时以小写和大写形式出现的字母个数。
#
# System V AMD64 ABI: rdi = word, 返回值 eax

    .text
    .globl  numberOfSpecialChars
    .type   numberOfSpecialChars, @function
numberOfSpecialChars:
    leaq    special_lower(%rip), %r8
    leaq    special_upper(%rip), %r9

    xorl    %ecx, %ecx
.Lnsc_clear:
    cmpl    $26, %ecx
    jge     .Lnsc_scan_init
    movb    $0, (%r8,%rcx)
    movb    $0, (%r9,%rcx)
    incl    %ecx
    jmp     .Lnsc_clear

.Lnsc_scan_init:
    xorl    %ecx, %ecx
.Lnsc_scan:
    movzbl  (%rdi,%rcx), %edx
    testl   %edx, %edx
    je      .Lnsc_count_init
    cmpl    $97, %edx               # 'a'
    jb      .Lnsc_check_upper
    cmpl    $122, %edx              # 'z'
    ja      .Lnsc_check_upper
    subl    $97, %edx
    movb    $1, (%r8,%rdx)
    jmp     .Lnsc_next

.Lnsc_check_upper:
    cmpl    $65, %edx               # 'A'
    jb      .Lnsc_next
    cmpl    $90, %edx               # 'Z'
    ja      .Lnsc_next
    subl    $65, %edx
    movb    $1, (%r9,%rdx)

.Lnsc_next:
    incl    %ecx
    jmp     .Lnsc_scan

.Lnsc_count_init:
    xorl    %eax, %eax              # count = 0
    xorl    %ecx, %ecx
.Lnsc_count:
    cmpl    $26, %ecx
    jge     .Lnsc_done
    cmpb    $0, (%r8,%rcx)
    je      .Lnsc_count_next
    cmpb    $0, (%r9,%rcx)
    je      .Lnsc_count_next
    incl    %eax
.Lnsc_count_next:
    incl    %ecx
    jmp     .Lnsc_count

.Lnsc_done:
    ret
    .size   numberOfSpecialChars, .-numberOfSpecialChars

    .bss
special_lower:
    .zero   26
special_upper:
    .zero   26

    .section .note.GNU-stack,"",@progbits