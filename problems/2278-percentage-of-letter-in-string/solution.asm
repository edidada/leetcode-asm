; LeetCode 2278. Percentage of Letter in String
; int percentageLetter(char *s, char letter)
; 统计 letter 出现的次数和字符串长度，返回 count * 100 / len。
;
; System V AMD64 ABI: rdi = s, esi = letter, 返回值 eax

default rel

section .text
global percentageLetter
percentageLetter:
    xor     eax, eax                ; 出现次数
    xor     ecx, ecx                ; 长度

.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    cmp     dl, sil
    jne     .next
    inc     eax
.next:
    inc     ecx
    jmp     .loop

.done:
    test    ecx, ecx
    jz      .zero
    imul    eax, eax, 100
    xor     edx, edx
    div     ecx                     ; 无符号除法，向下取整
    ret
.zero:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
