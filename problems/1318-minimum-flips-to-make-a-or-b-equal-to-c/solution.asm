; LeetCode 1318. Minimum Flips to Make a OR b Equal to c
; int minFlips(int a, int b, int c)
;
; 逐位判定：c 的该位为 0 时需要把 a、b 该位的 1 全部翻掉；
; c 的该位为 1 时，a、b 该位都为 0 才需要翻 1 次。

section .text
global minFlips
minFlips:
    xor     ecx, ecx
    xor     r8d, r8d
.lp:
    cmp     ecx, 32
    jge     .done
    mov     r9d, edi
    and     r9d, 1
    mov     r10d, esi
    and     r10d, 1
    mov     r11d, edx
    and     r11d, 1
    test    r11d, r11d
    jnz     .cone
    add     r8d, r9d
    add     r8d, r10d
    jmp     .nx
.cone:
    mov     eax, r9d
    or      eax, r10d
    jnz     .nx
    inc     r8d
.nx:
    shr     edi, 1
    shr     esi, 1
    shr     edx, 1
    inc     ecx
    jmp     .lp
.done:
    mov     eax, r8d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits