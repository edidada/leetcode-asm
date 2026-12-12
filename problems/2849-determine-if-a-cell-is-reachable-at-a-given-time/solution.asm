; LeetCode 2849. Determine if a Cell Is Reachable at a Given Time
; bool isReachableAtTime(int sx, int sy, int fx, int fy, int t)
;
; 最少步数是切比雪夫距离；起点终点相同时需要特判 t == 1。

section .text
global isReachableAtTime
isReachableAtTime:
    mov     eax, edi
    sub     eax, edx
    mov     r9d, eax
    test    r9d, r9d
    jge     .a1
    neg     r9d
.a1:
    mov     eax, esi
    sub     eax, ecx
    mov     r10d, eax
    test    r10d, r10d
    jge     .a2
    neg     r10d
.a2:
    cmp     r9d, r10d
    jge     .m
    mov     r9d, r10d
.m:
    ; r9d = 最少步数
    cmp     r9d, 0
    jne     .nz
    cmp     r8d, 1
    je      .no
    mov     eax, 1
    ret
.nz:
    cmp     r9d, r8d
    jg      .no
    mov     eax, 1
    ret
.no:
    xor     eax, eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
