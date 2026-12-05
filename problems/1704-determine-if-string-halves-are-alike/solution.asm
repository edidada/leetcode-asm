; LeetCode 1704. Determine if String Halves Are Alike
; bool halvesAreAlike(char *s)
; 分别统计前后两半中元音字母的个数，相等则返回 true。
;
; System V AMD64 ABI: rdi = s, 返回值 eax (0/1)

default rel

section .text
global halvesAreAlike
halvesAreAlike:
    xor     ecx, ecx
.len_loop:
    cmp     byte [rdi + rcx], 0
    je      .len_done
    inc     ecx
    jmp     .len_loop

.len_done:
    mov     r10d, ecx               ; total length
    mov     edx, ecx
    shr     edx, 1                  ; half = length / 2
    xor     r8d, r8d                ; vowels in first half
    xor     r9d, r9d                ; vowels in second half
    xor     ecx, ecx

.first:
    cmp     ecx, edx
    jge     .second
    mov     al, byte [rdi + rcx]
    call    .is_vowel
    add     r8d, eax
    inc     ecx
    jmp     .first

.second:
    cmp     ecx, r10d
    jge     .done
    mov     al, byte [rdi + rcx]
    call    .is_vowel
    add     r9d, eax
    inc     ecx
    jmp     .second

.done:
    xor     eax, eax
    cmp     r8d, r9d
    sete    al
    ret

; 输入 al = 字符，返回 eax = 1 表示元音，0 表示非元音
.is_vowel:
    or      al, 32
    cmp     al, 'a'
    je      .v_yes
    cmp     al, 'e'
    je      .v_yes
    cmp     al, 'i'
    je      .v_yes
    cmp     al, 'o'
    je      .v_yes
    cmp     al, 'u'
    je      .v_yes
    xor     eax, eax
    ret
.v_yes:
    mov     eax, 1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
