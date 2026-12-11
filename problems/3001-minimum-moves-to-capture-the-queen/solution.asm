; LeetCode 3001. Minimum Moves to Capture the Queen
; int minMovesToCaptureTheQueen(int a, int b, int c, int d, int e, int f)
;
default rel

section .text
global minMovesToCaptureTheQueen
minMovesToCaptureTheQueen:
    cmp     edi, r8d
    jne     .rowchk
    cmp     edx, edi
    jne     .one
    mov     eax, esi
    cmp     eax, r9d
    jle     .c1
    mov     eax, r9d
.c1:
    mov     r10d, esi
    cmp     r10d, r9d
    jge     .c2
    mov     r10d, r9d
.c2:
    cmp     ecx, eax
    jle     .one
    cmp     ecx, r10d
    jge     .one
    jmp     .bishop
.rowchk:
    cmp     esi, r9d
    jne     .bishop
    cmp     edx, esi
    jne     .one
    mov     eax, edi
    cmp     eax, r8d
    jle     .r1
    mov     eax, r8d
.r1:
    mov     r10d, edi
    cmp     r10d, r8d
    jge     .r2
    mov     r10d, r8d
.r2:
    cmp     ecx, eax
    jle     .one
    cmp     ecx, r10d
    jge     .one
.bishop:
    mov     eax, edx
    sub     eax, r8d
    mov     r11d, eax
    sar     r11d, 31
    xor     eax, r11d
    sub     eax, r11d
    mov     r10d, ecx
    sub     r10d, r9d
    mov     r11d, r10d
    sar     r11d, 31
    xor     r10d, r11d
    sub     r10d, r11d
    cmp     eax, r10d
    jne     .two
    mov     eax, edi
    sub     eax, r8d
    mov     r11d, eax
    sar     r11d, 31
    xor     eax, r11d
    sub     eax, r11d
    mov     r10d, esi
    sub     r10d, r9d
    mov     r11d, r10d
    sar     r11d, 31
    xor     r10d, r11d
    sub     r10d, r11d
    cmp     eax, r10d
    jne     .one
    mov     eax, edx
    cmp     eax, r8d
    jle     .b1
    mov     eax, r8d
.b1:
    mov     r10d, edx
    cmp     r10d, r8d
    jge     .b2
    mov     r10d, r8d
.b2:
    cmp     edi, eax
    jle     .one
    cmp     edi, r10d
    jge     .one
    jmp     .two
.one:
    mov     eax, 1
    ret
.two:
    mov     eax, 2
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
