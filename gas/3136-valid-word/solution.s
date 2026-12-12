# LeetCode 3136. Valid Word
# bool isValid(char *word)
# 单词至少 3 个字符，只包含字母和数字，且至少有一个元音和一个辅音。
#
# System V AMD64 ABI: rdi = word, 返回值 al

    .text
    .globl  isValid
    .type   isValid, @function
isValid:
    xorl    %ecx, %ecx              # 长度
    xorl    %r8d, %r8d              # 是否出现元音
    xorl    %r9d, %r9d              # 是否出现辅音

.Liv_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Liv_end
    incl    %ecx

    cmpb    $48, %al                # '0'
    jb      .Liv_check_letter
    cmpb    $57, %al                # '9'
    jbe     .Liv_loop               # 数字

.Liv_check_letter:
    movl    %eax, %edx
    cmpb    $65, %al                # 'A'
    jb      .Liv_lower_done
    cmpb    $90, %al                # 'Z'
    ja      .Liv_lower_done
    addl    $32, %edx               # 转小写
.Liv_lower_done:
    cmpb    $97, %dl                # 'a'
    jb      .Liv_invalid
    cmpb    $122, %dl               # 'z'
    ja      .Liv_invalid

    cmpb    $97, %dl                # 'a'
    je      .Liv_vowel
    cmpb    $101, %dl               # 'e'
    je      .Liv_vowel
    cmpb    $105, %dl               # 'i'
    je      .Liv_vowel
    cmpb    $111, %dl               # 'o'
    je      .Liv_vowel
    cmpb    $117, %dl               # 'u'
    je      .Liv_vowel
    movl    $1, %r9d                # 辅音
    jmp     .Liv_loop

.Liv_vowel:
    movl    $1, %r8d
    jmp     .Liv_loop

.Liv_end:
    cmpl    $3, %ecx
    jl      .Liv_invalid
    testl   %r8d, %r8d
    jz      .Liv_invalid
    testl   %r9d, %r9d
    jz      .Liv_invalid
    movl    $1, %eax
    ret

.Liv_invalid:
    xorl    %eax, %eax
    ret
    .size   isValid, .-isValid

    .section .note.GNU-stack,"",@progbits