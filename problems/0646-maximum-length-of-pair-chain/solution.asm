; LeetCode 646. Maximum Length of Pair Chain
; int findLongestChain(int **pairs, int pairsSize, int *pairsColSize)
; 按右端点升序排序后贪心扫一遍，右端点 < 下一个左端点即接上。
;
; System V AMD64 ABI: rdi = pairs, esi = pairsSize, rdx = pairsColSize, 返回值 eax

default rel

section .text
global findLongestChain
findLongestChain:
    lea     r11, [rel l646]
    lea     r10, [rel r646]
    mov     ecx, esi
    xor     eax, eax
.copy:
    cmp     eax, ecx
    jge     .sort
    movsxd  r8, eax
    mov     r9, [rdi + r8*8]
    mov     edx, [r9]
    mov     [r11 + r8*4], edx
    mov     edx, [r9 + 4]
    mov     [r10 + r8*4], edx
    inc     eax
    jmp     .copy
.sort:
    mov     eax, 1
.outer:
    cmp     eax, ecx
    jge     .greedy
    movsxd  r8, eax
    mov     edx, [r10 + r8*4]
    mov     r9d, [r11 + r8*4]
    mov     r8d, eax
    dec     r8d
.inner:
    cmp     r8d, 0
    jl      .place
    movsxd  rdi, r8d
    mov     esi, [r10 + rdi*4]
    cmp     esi, edx
    jle     .place
    mov     [r10 + rdi*4 + 4], esi
    mov     esi, [r11 + rdi*4]
    mov     [r11 + rdi*4 + 4], esi
    dec     r8d
    jmp     .inner
.place:
    movsxd  rdi, r8d
    mov     [r10 + rdi*4 + 4], edx
    mov     [r11 + rdi*4 + 4], r9d
    inc     eax
    jmp     .outer
.greedy:
    xor     eax, eax
    mov     edx, 0x80000000
    xor     r8d, r8d
.gl:
    cmp     r8d, ecx
    jge     .done
    movsxd  rdi, r8d
    mov     esi, [r11 + rdi*4]
    cmp     esi, edx
    jle     .gn
    inc     eax
    mov     edx, [r10 + rdi*4]
.gn:
    inc     r8d
    jmp     .gl
.done:
    ret

section .bss
l646: resd 1024
r646: resd 1024

section .note.GNU-stack noalloc noexec nowrite progbits