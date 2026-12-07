; LeetCode 264. Ugly Number II
; int nthUglyNumber(int n)
; 三指针 DP。
;
; System V AMD64 ABI: edi = n

default rel

section .bss
align 8
ug_dp:
    resd 2000

section .text
global nthUglyNumber
nthUglyNumber:
    lea     r8, [rel ug_dp]
    mov     dword [r8], 1
    xor     r9d, r9d
    xor     r10d, r10d
    xor     r11d, r11d
    mov     ecx, 1
.loop:
    cmp     ecx, edi
    jge     .done
    mov     eax, dword [r8 + r9 * 4]
    shl     eax, 1
    mov     edx, dword [r8 + r10 * 4]
    mov     esi, edx
    add     esi, edx
    add     esi, edx
    cmp     esi, eax
    jge     .m1
    mov     eax, esi
.m1:
    mov     edx, dword [r8 + r11 * 4]
    mov     esi, edx
    shl     esi, 2
    add     esi, edx
    cmp     esi, eax
    jge     .m2
    mov     eax, esi
.m2:
    mov     dword [r8 + rcx * 4], eax
    mov     edx, dword [r8 + r9 * 4]
    shl     edx, 1
    cmp     edx, eax
    jne     .adv3
    inc     r9d
.adv3:
    mov     edx, dword [r8 + r10 * 4]
    mov     esi, edx
    add     esi, edx
    add     esi, edx
    cmp     esi, eax
    jne     .adv5
    inc     r10d
.adv5:
    mov     edx, dword [r8 + r11 * 4]
    mov     esi, edx
    shl     esi, 2
    add     esi, edx
    cmp     esi, eax
    jne     .next
    inc     r11d
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, edi
    dec     eax
    mov     eax, dword [r8 + rax * 4]
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
