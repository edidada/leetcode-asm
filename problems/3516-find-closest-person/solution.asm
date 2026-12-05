; LeetCode 3516. Find Closest Person
; int findClosest(int x, int y, int z)
; 比较 |x - z| 与 |y - z|：更近返回 1，更远返回 2，相同返回 0。
;
; System V AMD64 ABI: edi = x, esi = y, edx = z

default rel

section .text
global findClosest
findClosest:
    mov     eax, edi
    sub     eax, edx
    mov     ecx, eax
    sar     ecx, 31
    xor     eax, ecx
    sub     eax, ecx                ; eax = |x - z|

    mov     r8d, esi
    sub     r8d, edx
    mov     ecx, r8d
    sar     ecx, 31
    xor     r8d, ecx
    sub     r8d, ecx                ; r8d = |y - z|

    cmp     eax, r8d
    jl      .first
    jg      .second
    xor     eax, eax
    ret

.first:
    mov     eax, 1
    ret

.second:
    mov     eax, 2
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
