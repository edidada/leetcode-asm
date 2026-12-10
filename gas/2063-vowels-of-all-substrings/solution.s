# LeetCode 2063. Vowels of All Substrings
# long long countVowels(char *word)
# 统计每个元音对答案的贡献：位于下标 i 的元音出现在 (i+1)*(n-i) 个子串中。
#
# System V AMD64 ABI: rdi = word

    .text
    .globl  countVowels
    .type   countVowels, @function
countVowels:
    xorl    %r8d, %r8d
.Lcv_len_loop:
    cmpb    $0, (%rdi,%r8)
    je      .Lcv_len_done
    incl    %r8d
    jmp     .Lcv_len_loop
.Lcv_len_done:
    xorl    %eax, %eax              # total (64-bit)
    xorl    %ecx, %ecx              # i

.Lcv_loop:
    cmpl    %r8d, %ecx
    jge     .Lcv_done
    movb    (%rdi,%rcx), %dl
    cmpb    $97, %dl                # 'a'
    je      .Lcv_vowel
    cmpb    $101, %dl               # 'e'
    je      .Lcv_vowel
    cmpb    $105, %dl               # 'i'
    je      .Lcv_vowel
    cmpb    $111, %dl               # 'o'
    je      .Lcv_vowel
    cmpb    $117, %dl               # 'u'
    je      .Lcv_vowel
    cmpb    $65, %dl                # 'A'
    je      .Lcv_vowel
    cmpb    $69, %dl                # 'E'
    je      .Lcv_vowel
    cmpb    $73, %dl                # 'I'
    je      .Lcv_vowel
    cmpb    $79, %dl                # 'O'
    je      .Lcv_vowel
    cmpb    $85, %dl                # 'U'
    jne     .Lcv_next

.Lcv_vowel:
    leal    1(%rcx), %edx
    movslq  %edx, %rdx
    movl    %r8d, %r9d
    subl    %ecx, %r9d
    movslq  %r9d, %r9
    imulq   %r9, %rdx
    addq    %rdx, %rax
.Lcv_next:
    incl    %ecx
    jmp     .Lcv_loop
.Lcv_done:
    ret
    .size   countVowels, .-countVowels

    .section .note.GNU-stack,"",@progbits