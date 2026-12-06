; LeetCode 1492. The kth Factor of n
; int kthFactor(int n, int k)
; 从小到大枚举因子，找到第 k 个即返回，否则返回 -1。
;
; System V AMD64 ABI: edi = n, esi = k

default rel

section .text
global kthFactor
kthFactor:
    xor     r9d, r9d                ; 已找到的因子个数
    mov     ecx, 1                  ; 枚举的因子
.loop:
    cmp     ecx, edi
    jg      .not_found
    mov     eax, edi
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .next
    inc     r9d
    cmp     r9d, esi
    je      .found
.next:
    inc     ecx
    jmp     .loop

.found:
    mov     eax, ecx
    ret
.not_found:
    mov     eax, -1
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
