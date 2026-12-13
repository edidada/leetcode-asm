; LeetCode 647. Palindromic Substrings
; int countSubstrings(char *s)
; 枚举 2n-1 个中心向两边扩展，统计回文子串个数。
;
; System V AMD64 ABI: rdi = s, 返回值 eax

default rel

section .text
global countSubstrings
countSubstrings:
    xor     r8d, r8d
.len:
    cmp     byte [rdi + r8], 0
    je      .got
    inc     r8d
    jmp     .len
.got:
    xor     eax, eax
    xor     ecx, ecx
.outer:
    cmp     ecx, r8d
    jge     .done
    mov     r9d, ecx
    mov     r10d, ecx
.odd:
    cmp     r9d, 0
    jl      .odde
    cmp     r10d, r8d
    jge     .odde
    movsxd  r11, r9d
    movzx   edx, byte [rdi + r11]
    movsxd  r11, r10d
    cmp     dl, [rdi + r11]
    jne     .odde
    inc     eax
    dec     r9d
    inc     r10d
    jmp     .odd
.odde:
    mov     r9d, ecx
    lea     r10d, [rcx + 1]
.even:
    cmp     r9d, 0
    jl      .evene
    cmp     r10d, r8d
    jge     .evene
    movsxd  r11, r9d
    movzx   edx, byte [rdi + r11]
    movsxd  r11, r10d
    cmp     dl, [rdi + r11]
    jne     .evene
    inc     eax
    dec     r9d
    inc     r10d
    jmp     .even
.evene:
    inc     ecx
    jmp     .outer
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits