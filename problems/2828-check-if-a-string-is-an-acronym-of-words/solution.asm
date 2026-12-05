; LeetCode 2828. Check if a String Is an Acronym of Words
; bool isAcronym(char **words, int wordsSize, char *s)
; 缩写必须与单词数量等长，且第 i 个字符等于 words[i] 的首字母。
;
; System V AMD64 ABI: rdi = words, esi = wordsSize, rdx = s, 返回值 eax = 0/1

default rel

section .text
global isAcronym
isAcronym:
    xor     ecx, ecx
.length:
    cmp     byte [rdx + rcx], 0
    je      .length_done
    inc     ecx
    jmp     .length

.length_done:
    cmp     ecx, esi
    jne     .no

    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .yes
    mov     r8, qword [rdi + rcx*8]
    mov     al, byte [r8]
    cmp     al, byte [rdx + rcx]
    jne     .no
    inc     ecx
    jmp     .loop

.yes:
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
