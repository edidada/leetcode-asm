; LeetCode 2086. Minimum Number of Food Buckets to Feed the Hamsters
; int minimumBuckets(char *hamsters)
; 贪心：遇到还没被喂食的 'H'，优先在 i+1 放桶（可同时喂到 i 与 i+2）；
; 若 i+1 不可用则尝试 i-1；都不可行则返回 -1。
;
; System V AMD64 ABI: rdi = hamsters

default rel

section .text
global minimumBuckets
minimumBuckets:
    xor     eax, eax                ; bucket count
    xor     ecx, ecx                ; i

.loop:
    mov     dl, byte [rdi + rcx]
    test    dl, dl
    jz      .done
    cmp     dl, 'H'
    jne     .next

    ; 左边已经有桶就直接跳过
    test    rcx, rcx
    jz      .place_right
    cmp     byte [rdi + rcx - 1], 'B'
    je      .next

.place_right:
    ; 优先在 i+1 放桶
    lea     r8, [rcx + 1]
    cmp     byte [rdi + r8], '.'
    jne     .try_left
    mov     byte [rdi + r8], 'B'
    inc     eax
    jmp     .next

.try_left:
    ; 末尾的 H 只能在 i-1 放桶
    test    rcx, rcx
    jz      .impossible
    cmp     byte [rdi + rcx - 1], '.'
    jne     .impossible
    mov     byte [rdi + rcx - 1], 'B'
    inc     eax

.next:
    inc     rcx
    jmp     .loop

.impossible:
    mov     eax, -1
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
