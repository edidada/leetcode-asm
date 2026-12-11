# LeetCode 2828. Check if a String Is an Acronym of Words
# bool isAcronym(char **words, int wordsSize, char *s)
# 缩写必须与单词数量等长，且第 i 个字符等于 words[i] 的首字母。
#
# System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = s, 返回值 eax = 0/1

    .text
    .globl  isAcronym
    .type   isAcronym, @function
isAcronym:
    xorl    %ecx, %ecx
.Lia_length:
    cmpb    $0, (%rdx,%rcx)
    je      .Lia_length_done
    incl    %ecx
    jmp     .Lia_length

.Lia_length_done:
    cmpl    %esi, %ecx
    jne     .Lia_no

    xorl    %ecx, %ecx
.Lia_loop:
    cmpl    %esi, %ecx
    jge     .Lia_yes
    movq    (%rdi,%rcx,8), %r8
    movzbl  (%r8), %eax
    cmpb    (%rdx,%rcx), %al
    jne     .Lia_no
    incl    %ecx
    jmp     .Lia_loop

.Lia_yes:
    movl    $1, %eax
    ret
.Lia_no:
    xorl    %eax, %eax
    ret
    .size   isAcronym, .-isAcronym

    .section .note.GNU-stack,"",@progbits