; LeetCode 3096. Minimum Levels to Gain More Points
; int minimumLevels(int* possible, int possibleSize)
;
default rel

section .text
global minimumLevels
minimumLevels:
    xor     eax, eax
    xor     ecx, ecx
.t:
    cmp     ecx, esi
    jge     .td
    movsxd  rdx, ecx
    mov     edx, [rdi + rdx*4]
    test    edx, edx
    jz      .neg
    inc     eax
    jmp     .n
.neg:
    dec     eax
.n:
    inc     ecx
    jmp     .t
.td:
    mov     r8d, eax
    xor     r9d, r9d
    xor     ecx, ecx
.l:
    mov     edx, esi
    dec     edx
    cmp     ecx, edx
    jge     .nf
    movsxd  rdx, ecx
    mov     edx, [rdi + rdx*4]
    test    edx, edx
    jz      .lneg
    inc     r9d
    jmp     .chk
.lneg:
    dec     r9d
.chk:
    mov     edx, r8d
    sub     edx, r9d
    cmp     r9d, edx
    jle     .nx
    mov     eax, ecx
    inc     eax
    ret
.nx:
    inc     ecx
    jmp     .l
.nf:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
