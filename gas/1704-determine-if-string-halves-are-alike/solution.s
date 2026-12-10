# LeetCode 1704. Determine if String Halves Are Alike
# bool halvesAreAlike(char *s)
# 分别统计前后两半中元音字母的个数，相等则返回 true。
#
# System V AMD64 ABI: rdi = s, 返回值 eax (0/1)

    .text
    .globl  halvesAreAlike
    .type   halvesAreAlike, @function
halvesAreAlike:
    xorl    %ecx, %ecx
.Lha_len_loop:
    cmpb    $0, (%rdi,%rcx)
    je      .Lha_len_done
    incl    %ecx
    jmp     .Lha_len_loop

.Lha_len_done:
    movl    %ecx, %r10d             # total length
    movl    %ecx, %edx
    shrl    $1, %edx                # half = length / 2
    xorl    %r8d, %r8d              # vowels in first half
    xorl    %r9d, %r9d              # vowels in second half
    xorl    %ecx, %ecx

.Lha_first:
    cmpl    %edx, %ecx
    jge     .Lha_second
    movb    (%rdi,%rcx), %al
    call    .Lha_is_vowel
    addl    %eax, %r8d
    incl    %ecx
    jmp     .Lha_first

.Lha_second:
    cmpl    %r10d, %ecx
    jge     .Lha_done
    movb    (%rdi,%rcx), %al
    call    .Lha_is_vowel
    addl    %eax, %r9d
    incl    %ecx
    jmp     .Lha_second

.Lha_done:
    xorl    %eax, %eax
    cmpl    %r9d, %r8d
    sete    %al
    ret
    .size   halvesAreAlike, .-halvesAreAlike

# 输入 al = 字符，返回 eax = 1 表示元音，0 表示非元音
.Lha_is_vowel:
    orb     $32, %al
    cmpb    $97, %al                # 'a'
    je      .Lha_v_yes
    cmpb    $101, %al               # 'e'
    je      .Lha_v_yes
    cmpb    $105, %al               # 'i'
    je      .Lha_v_yes
    cmpb    $111, %al               # 'o'
    je      .Lha_v_yes
    cmpb    $117, %al               # 'u'
    je      .Lha_v_yes
    xorl    %eax, %eax
    ret
.Lha_v_yes:
    movl    $1, %eax
    ret

    .section .note.GNU-stack,"",@progbits