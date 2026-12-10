; LeetCode 768. Max Chunks To Make Sorted II
; int maxChunksToSorted(int *arr, int arrSize)
;
; 前缀最大值 pmax[i] 与后缀最小值 smin[i]；若 pmax[i] <= smin[i+1]，
; 说明切在 i 与 i+1 之间不会破坏全局有序，可以多切一刀。

default rel
%define MAXN 10000

section .bss
align 4
g_pmax: resd MAXN
g_smin: resd MAXN

section .text
global maxChunksToSorted
maxChunksToSorted:
    push    rbx
    push    r12
    push    r13
    push    r14

    mov     rbx, rdi
    mov     r12d, esi

    lea     rdi, [rel g_pmax]
    xor     ecx, ecx
    xor     eax, eax
.pmax:
    cmp     ecx, r12d
    jge     .smin_init
    movsxd  rdx, ecx
    mov     esi, [rbx + rdx*4]
    cmp     esi, eax
    jle     .pstore
    mov     eax, esi
.pstore:
    mov     [rdi + rdx*4], eax
    inc     ecx
    jmp     .pmax

.smin_init:
    lea     rdi, [rel g_smin]
    mov     ecx, r12d
    dec     ecx
    mov     eax, 0x7fffffff
.smin:
    test    ecx, ecx
    js      .count
    movsxd  rdx, ecx
    mov     esi, [rbx + rdx*4]
    cmp     esi, eax
    jge     .sstore
    mov     eax, esi
.sstore:
    mov     [rdi + rdx*4], eax
    dec     ecx
    jmp     .smin

.count:
    mov     r13d, 1
    xor     ecx, ecx
.loop:
    mov     eax, r12d
    dec     eax
    cmp     ecx, eax
    jge     .done
    movsxd  rdx, ecx
    lea     rdi, [rel g_pmax]
    mov     eax, [rdi + rdx*4]
    lea     rdi, [rel g_smin]
    mov     esi, [rdi + rdx*4 + 4]
    cmp     eax, esi
    jg      .lnext
    inc     r13d
.lnext:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, r13d

    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits