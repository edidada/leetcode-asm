; LeetCode 1475. Final Prices With a Special Discount in a Shop
; int *finalPrices(int *prices, int pricesSize, int *returnSize)
; 对每个价格向右找第一个小于等于它的价格作为折扣，找不到则不打折。
;
; System V AMD64 ABI: rdi = prices, esi = pricesSize, rdx = returnSize

default rel

section .bss
align 4
discount_buffer:
    resd 500

section .text
global finalPrices
finalPrices:
    lea     r8, [rel discount_buffer]
    mov     dword [rdx], esi        ; returnSize = pricesSize
    xor     ecx, ecx                ; i

.outer:
    cmp     ecx, esi
    jge     .done
    mov     r9d, dword [rdi + rcx*4] ; price
    mov     r10d, r9d                ; final price
    lea     r11d, [rcx + 1]          ; j
.inner:
    cmp     r11d, esi
    jge     .store
    mov     eax, dword [rdi + r11*4]
    cmp     eax, r9d
    jg      .j_next
    sub     r10d, eax
    jmp     .store
.j_next:
    inc     r11d
    jmp     .inner
.store:
    mov     dword [r8 + rcx*4], r10d
    inc     ecx
    jmp     .outer

.done:
    mov     rax, r8
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
