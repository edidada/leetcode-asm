# LeetCode 2586. Count the Number of Vowel Strings in Range
# int vowelStrings(char **words, int wordsSize, int left, int right)
# 检查区间 [left, right] 内每个单词的首字符和尾字符是否都是元音。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, edx = left, ecx = right

    .text
    .globl  vowelStrings
    .type   vowelStrings, @function
vowelStrings:
    xorl    %r9d, %r9d              # count = 0
    movl    %edx, %r8d              # i = left
.Lvs_loop:
    cmpl    %ecx, %r8d
    jg      .Lvs_done
    movq    (%rdi,%r8,8), %r11      # word 指针

    movzbl  (%r11), %eax
    call    .Lis_vowel
    testl   %eax, %eax
    jz      .Lvs_next

    # 找到字符串结尾
    movq    %r11, %r10
.Lvs_find_end:
    cmpb    $0, (%r10)
    je      .Lvs_at_end
    incq    %r10
    jmp     .Lvs_find_end
.Lvs_at_end:
    movzbl  -1(%r10), %eax
    call    .Lis_vowel
    testl   %eax, %eax
    jz      .Lvs_next
    incl    %r9d

.Lvs_next:
    incl    %r8d
    jmp     .Lvs_loop

.Lvs_done:
    movl    %r9d, %eax
    ret
    .size   vowelStrings, .-vowelStrings

# 输入 al = 字符，输出 eax = 1/0（只处理小写字母）
.Lis_vowel:
    movzbl  %al, %eax
    subl    $97, %eax               # 'a'
    cmpl    $25, %eax
    ja      .Liv_no
    leaq    vowel_table(%rip), %r10
    movzbl  (%r10,%rax), %eax
    ret
.Liv_no:
    xorl    %eax, %eax
    ret

    .section .rodata
vowel_table:
    .byte   1, 0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0
    .byte   0, 0, 0, 0, 1, 0, 0, 0, 0, 0

    .section .note.GNU-stack,"",@progbits