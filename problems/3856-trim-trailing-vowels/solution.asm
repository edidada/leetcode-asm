; LeetCode 3856. Trim Trailing Vowels
; char *trimTrailingVowels(char *s)
; 从末尾开始把连续的元音全部截掉，遇到非元音就停。
;
; System V AMD64 ABI: rdi = s

default rel

section .text
global trimTrailingVowels
trimTrailingVowels:
    mov     rax, rdi                ; 返回原指针
    xor     ecx, ecx
.len:
    cmp     byte [rdi + rcx], 0
    je      .trim
    inc     ecx
    jmp     .len
.trim:
    test    ecx, ecx
    jz      .fin
    movsxd  rdx, ecx
    movzx   esi, byte [rdi + rdx - 1]
    cmp     esi, 97
    je      .cut
    cmp     esi, 101
    je      .cut
    cmp     esi, 105
    je      .cut
    cmp     esi, 111
    je      .cut
    cmp     esi, 117
    je      .cut
    jmp     .fin
.cut:
    dec     ecx
    movsxd  rdx, ecx
    mov     byte [rdi + rdx], 0
    jmp     .trim
.fin:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits