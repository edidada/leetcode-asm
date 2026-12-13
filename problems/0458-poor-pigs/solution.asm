; LeetCode 458. Poor Pigs
; int poorPigs(int buckets, int minutesToDie, int minutesToTest)
; 每只猪可区分 (minutesToTest / minutesToDie + 1) 种状态，求最小 p 使该值^p >= buckets。
;
; System V AMD64 ABI: edi = buckets, esi = minutesToDie, edx = minutesToTest

default rel

section .text
global poorPigs
poorPigs:
    mov     eax, edx
    xor     edx, edx
    div     esi
    inc     eax
    mov     r8d, eax
    xor     ecx, ecx
    mov     eax, 1
.loop:
    cmp     eax, edi
    jae     .done
    imul    eax, r8d
    inc     ecx
    jmp     .loop
.done:
    mov     eax, ecx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
