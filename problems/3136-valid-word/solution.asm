; LeetCode 3136. Valid Word
; bool isValid(char *word)
; 单词至少 3 个字符，只包含字母和数字，且至少有一个元音和一个辅音。
;
; System V AMD64 ABI: rdi = word, 返回值 al

default rel

section .text
global isValid
isValid:
    xor     ecx, ecx                ; 长度
    xor     r8d, r8d                ; 是否出现元音
    xor     r9d, r9d                ; 是否出现辅音

.loop:
    movzx   eax, byte [rdi + rcx]
    test    al, al
    jz      .end
    inc     ecx

    cmp     al, '0'
    jb      .check_letter
    cmp     al, '9'
    jbe     .loop                   ; 数字

.check_letter:
    mov     edx, eax
    cmp     al, 'A'
    jb      .lower_done
    cmp     al, 'Z'
    ja      .lower_done
    add     edx, 32                 ; 转小写
.lower_done:
    cmp     edx, 'a'
    jb      .invalid
    cmp     edx, 'z'
    ja      .invalid

    cmp     edx, 'a'
    je      .vowel
    cmp     edx, 'e'
    je      .vowel
    cmp     edx, 'i'
    je      .vowel
    cmp     edx, 'o'
    je      .vowel
    cmp     edx, 'u'
    je      .vowel
    mov     r9d, 1                  ; 辅音
    jmp     .loop

.vowel:
    mov     r8d, 1
    jmp     .loop

.end:
    cmp     ecx, 3
    jl      .invalid
    test    r8d, r8d
    jz      .invalid
    test    r9d, r9d
    jz      .invalid
    mov     eax, 1
    ret

.invalid:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
