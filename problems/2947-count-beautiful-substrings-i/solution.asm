; LeetCode 2947. Count Beautiful Substrings I
; int beautifulSubstrings(char* s, int k)
;
default rel

section .text
global beautifulSubstrings
beautifulSubstrings:
    push    rbx
    xor     r10d, r10d
.len:
    movsxd  r11, r10d
    cmp     byte [rdi + r11], 0
    je      .lend
    inc     r10d
    jmp     .len
.lend:
    xor     ebx, ebx
    xor     r8d, r8d
.ol:
    cmp     r8d, r10d
    jge     .old
    xor     r9d, r9d
    mov     r11d, r8d
.il:
    cmp     r11d, r10d
    jge     .ild
    movsxd  rcx, r11d
    movzx   ecx, byte [rdi + rcx]
    cmp     cl, 'a'
    je      .vow
    cmp     cl, 'e'
    je      .vow
    cmp     cl, 'i'
    je      .vow
    cmp     cl, 'o'
    je      .vow
    cmp     cl, 'u'
    je      .vow
    jmp     .chk
.vow:
    inc     r9d
.chk:
    mov     ecx, r11d
    sub     ecx, r8d
    inc     ecx
    sub     ecx, r9d
    cmp     ecx, r9d
    jne     .nx
    mov     eax, r9d
    imul    eax, ecx
    xor     edx, edx
    div     esi
    test    edx, edx
    jnz     .nx
    inc     ebx
.nx:
    inc     r11d
    jmp     .il
.ild:
    inc     r8d
    jmp     .ol
.old:
    mov     eax, ebx
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
