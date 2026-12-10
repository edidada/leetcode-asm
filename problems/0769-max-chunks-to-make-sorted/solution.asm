; LeetCode 769. Max Chunks To Make Sorted
; int maxChunksToSorted(int *arr, int arrSize)
;
; arr 是 0..n-1 的排列。扫描并维护前缀最大值，若 max == i，
; 说明前 i+1 个元素恰好是 0..i，可以切一刀。

default rel
section .text
global maxChunksToSorted
maxChunksToSorted:
    xor     ecx, ecx                ; i
    xor     eax, eax                ; 前缀最大值
    xor     edx, edx                ; 答案
.loop:
    cmp     ecx, esi
    jge     .done
    movsxd  r8, ecx
    mov     r9d, [rdi + r8*4]
    cmp     r9d, eax
    jle     .chk
    mov     eax, r9d
.chk:
    cmp     eax, ecx
    jne     .next
    inc     edx
.next:
    inc     ecx
    jmp     .loop
.done:
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits