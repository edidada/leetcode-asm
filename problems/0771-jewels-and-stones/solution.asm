; LeetCode 771. Jewels and Stones
; int numJewelsInStones(char *jewels, char *stones)
; 对每个石头字符，遍历 jewels 判断是否为宝石。
;
; System V AMD64 ABI: rdi = jewels, rsi = stones, 返回值 eax

default rel

section .text
global numJewelsInStones
numJewelsInStones:
    xor     eax, eax

.outer:
    mov     dl, byte [rsi]
    test    dl, dl
    jz      .done
    mov     rcx, rdi

.inner:
    mov     r8b, byte [rcx]
    test    r8b, r8b
    jz      .next_stone
    cmp     dl, r8b
    je      .count
    inc     rcx
    jmp     .inner

.count:
    inc     eax

.next_stone:
    inc     rsi
    jmp     .outer

.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
