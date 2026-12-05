; LeetCode 3477. Fruits Into Baskets II
; int numOfUnplacedFruits(int *fruits, int fruitsSize,
;                         int *baskets, int basketsSize)
; 每个水果依次放入第一个容量足够且尚未使用的篮子，统计放不下的数量。
;
; System V AMD64 ABI: rdi = fruits, esi = fruitsSize,
;                      rdx = baskets, ecx = basketsSize

default rel

section .bss
align 1
baskets_used:
    resb 256

section .text
global numOfUnplacedFruits
numOfUnplacedFruits:
    lea     r11, [rel baskets_used]
    xor     eax, eax
.zero_used:
    cmp     eax, ecx
    jge     .zero_done
    mov     byte [r11 + rax], 0
    inc     eax
    jmp     .zero_used
.zero_done:
    xor     r8d, r8d                ; i = 0
    xor     r10d, r10d              ; unplaced = 0

.outer:
    cmp     r8d, esi
    jge     .done
    mov     eax, dword [rdi + r8*4] ; current fruit
    xor     r9d, r9d                ; j = 0

.inner:
    cmp     r9d, ecx
    jge     .unplaced
    cmp     byte [r11 + r9], 0
    jne     .next_j
    cmp     dword [rdx + r9*4], eax
    jl      .next_j
    mov     byte [r11 + r9], 1      ; basket j used
    jmp     .next_fruit

.next_j:
    inc     r9d
    jmp     .inner

.unplaced:
    inc     r10d

.next_fruit:
    inc     r8d
    jmp     .outer

.done:
    mov     eax, r10d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
