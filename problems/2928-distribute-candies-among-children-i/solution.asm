; LeetCode 2928. Distribute Candies Among Children I
; int distributeCandies(int n, int limit)
; 枚举前两个孩子拿到的糖果数，第三个孩子的数量由总和确定，
; 并检查三个数量都不超过 limit。
;
; System V AMD64 ABI: edi = n, esi = limit, 返回值 eax

default rel

section .text
global distributeCandies
distributeCandies:
    xor     eax, eax                ; count = 0
    xor     ecx, ecx                ; a = 0

.outer:
    cmp     ecx, esi
    jg      .done
    xor     edx, edx                ; b = 0

.inner:
    cmp     edx, esi
    jg      .next_a
    mov     r8d, edi
    sub     r8d, ecx
    sub     r8d, edx                ; c = n - a - b
    js      .next_b
    cmp     r8d, esi
    jg      .next_b
    inc     eax

.next_b:
    inc     edx
    jmp     .inner

.next_a:
    inc     ecx
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
