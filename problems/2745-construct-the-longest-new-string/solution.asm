; LeetCode 2745. Construct the Longest New String
; int longestString(int x, int y, int z)
;
; AA 块与 BB 块必须交替，AB 块可插入任意位置。

section .text
global longestString
longestString:
    mov     r8d, edx                ; z
    mov     eax, edi                ; x
    mov     ecx, esi                ; y
    cmp     ecx, eax
    jge     .ok
    mov     r9d, eax
    mov     eax, ecx
    mov     ecx, r9d
.ok:
    ; eax = a, ecx = b
    mov     r9d, eax
    add     r9d, r9d
    add     r9d, r9d                ; 4a
    sub     ecx, eax                ; b - a
    cmp     ecx, 1
    jle     .e
    mov     ecx, 1
.e:
    add     ecx, ecx                ; 2*min(b-a,1)
    add     r9d, ecx
    mov     r10d, r8d
    add     r10d, r10d              ; 2z
    add     r9d, r10d
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
