; LeetCode 58. Length of Last Word
; int lengthOfLastWord(char *s)
; 先跳到字符串末尾，跳过尾部空格，再向前数最后一个单词。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global lengthOfLastWord
lengthOfLastWord:
    xor     ecx, ecx

.find_end:
    cmp     byte [rdi + rcx], 0
    je      .skip_trailing
    inc     ecx
    jmp     .find_end

.skip_trailing:
    dec     ecx

.skip_spaces:
    test    ecx, ecx
    js      .zero
    cmp     byte [rdi + rcx], ' '
    jne     .count
    dec     ecx
    jmp     .skip_spaces

.count:
    xor     eax, eax

.count_loop:
    test    ecx, ecx
    js      .done
    cmp     byte [rdi + rcx], ' '
    je      .done
    inc     eax
    dec     ecx
    jmp     .count_loop

.done:
    ret

.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
