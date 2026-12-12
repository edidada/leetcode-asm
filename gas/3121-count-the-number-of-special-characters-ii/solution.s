# LeetCode 3121. Count the Number of Special Characters II
# int numberOfSpecialChars(char *word)
# 记录每个字母最后一次出现的下标（小写）和第一次出现的下标（大写），
# 若两者都存在且最后一次小写出现在第一次大写之前，则该字母是特殊字母。
#
# System V AMD64 ABI: rdi = word, 返回值 eax

    .text
    .globl  numberOfSpecialChars
    .type   numberOfSpecialChars, @function
numberOfSpecialChars:
    leaq    scii_last_lower(%rip), %r8
    leaq    scii_first_upper(%rip), %r9
    xorl    %ecx, %ecx
.Lscii_init:
    cmpl    $26, %ecx
    jge     .Lscii_scan_init
    movl    $-1, (%r8,%rcx,4)
    movl    $0x7fffffff, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lscii_init
.Lscii_scan_init:
    xorl    %ecx, %ecx              # i = 0
.Lscii_scan:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    je      .Lscii_count_init
    cmpl    $97, %eax               # 'a'
    jb      .Lscii_upper
    cmpl    $122, %eax              # 'z'
    ja      .Lscii_next
    subl    $97, %eax
    movl    %ecx, (%r8,%rax,4)      # 最后一次小写
    jmp     .Lscii_next
.Lscii_upper:
    cmpl    $65, %eax               # 'A'
    jb      .Lscii_next
    cmpl    $90, %eax               # 'Z'
    ja      .Lscii_next
    subl    $65, %eax
    cmpl    $0x7fffffff, (%r9,%rax,4)
    jne     .Lscii_next
    movl    %ecx, (%r9,%rax,4)      # 第一次大写
.Lscii_next:
    incl    %ecx
    jmp     .Lscii_scan
.Lscii_count_init:
    xorl    %eax, %eax              # count = 0
    xorl    %ecx, %ecx
.Lscii_count:
    cmpl    $26, %ecx
    jge     .Lscii_done
    movl    (%r8,%rcx,4), %edx
    testl   %edx, %edx
    js      .Lscii_count_next
    movl    (%r9,%rcx,4), %esi
    cmpl    $0x7fffffff, %esi
    je      .Lscii_count_next
    cmpl    %esi, %edx
    jge     .Lscii_count_next
    incl    %eax
.Lscii_count_next:
    incl    %ecx
    jmp     .Lscii_count
.Lscii_done:
    ret
    .size   numberOfSpecialChars, .-numberOfSpecialChars

    .bss
    .align  4
scii_last_lower:
    .zero   104
scii_first_upper:
    .zero   104

    .section .note.GNU-stack,"",@progbits