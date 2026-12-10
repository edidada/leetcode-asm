# LeetCode 2042. Check if Numbers Are Ascending in a Sentence
# bool areNumbersAscending(char *s)
# 逐个 token 扫描，遇到数字就解析完整数字，并检查是否严格大于前一个数字。
#
# System V AMD64 ABI: rdi = s, 返回值 eax (0/1)

    .text
    .globl  areNumbersAscending
    .type   areNumbersAscending, @function
areNumbersAscending:
    movl    $-1, %r8d               # 前一个数字
    xorl    %ecx, %ecx              # 下标

.Lna_loop:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Lna_yes
    cmpb    $32, %al                # ' '
    je      .Lna_space
    cmpb    $48, %al                # '0'
    jb      .Lna_word
    cmpb    $57, %al                # '9'
    ja      .Lna_word

    xorl    %edx, %edx              # 解析数字
.Lna_parse:
    movb    (%rdi,%rcx), %al
    cmpb    $48, %al
    jb      .Lna_parsed
    cmpb    $57, %al
    ja      .Lna_parsed
    imull   $10, %edx, %edx
    movzbl  %al, %eax
    subl    $48, %eax
    addl    %eax, %edx
    incl    %ecx
    jmp     .Lna_parse

.Lna_parsed:
    cmpl    %r8d, %edx
    jle     .Lna_no                 # 必须严格递增
    movl    %edx, %r8d
    jmp     .Lna_loop

.Lna_space:
    incl    %ecx
    jmp     .Lna_loop

.Lna_word:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Lna_yes
    cmpb    $32, %al
    je      .Lna_loop
    incl    %ecx
    jmp     .Lna_word

.Lna_yes:
    movl    $1, %eax
    ret
.Lna_no:
    xorl    %eax, %eax
    ret
    .size   areNumbersAscending, .-areNumbersAscending

    .section .note.GNU-stack,"",@progbits