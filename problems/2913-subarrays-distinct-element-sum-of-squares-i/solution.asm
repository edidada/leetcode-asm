; LeetCode 2913. Subarrays Distinct Element Sum of Squares I
; int sumCounts(int* nums, int numsSize)
;
default rel

section .bss
align 4
seen9c: resd 128

section .text
global sumCounts
sumCounts:
    xor     eax, eax
    xor     r8d, r8d
.ol:
    cmp     r8d, esi
    jge     .old
    lea     r9, [rel seen9c]
    xor     ecx, ecx
.z:
    cmp     ecx, 101
    jge     .zd
    mov     dword [r9 + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     r10d, r10d
    mov     r11d, r8d
.il:
    cmp     r11d, esi
    jge     .ild
    movsxd  rdx, r11d
    mov     ecx, [rdi + rdx*4]
    movsxd  rcx, ecx
    cmp     dword [r9 + rcx*4], 0
    jne     .skip
    mov     dword [r9 + rcx*4], 1
    inc     r10d
.skip:
    mov     edx, r10d
    imul    edx, r10d
    add     eax, edx
    inc     r11d
    jmp     .il
.ild:
    inc     r8d
    jmp     .ol
.old:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
