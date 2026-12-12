; LeetCode 4130. Time Needed to Receive Candy
; int candyDistribution(int numAdults, int numChildren)
;
; 每 5 分钟开一袋 12 颗：先按 4 颗给成人、8 颗给儿童分发，
; 某个队列人数不足时，多出的糖果全给另一个队列。
; 儿童队列里 Bob 排在最后，所以只要儿童队列被清空，Bob 就已经拿到糖果。
; 直接按轮模拟即可（numAdults, numChildren <= 100）。
;
; System V AMD64 ABI: edi = numAdults, esi = numChildren

default rel

section .text
global candyDistribution
candyDistribution:
    mov     eax, edi                ; a = 成人剩余
    lea     ecx, [rsi + 1]          ; c = 儿童剩余（含 Bob）
    xor     edx, edx                ; t = 0（分钟）
.round:
    test    ecx, ecx
    jle     .done
    ; sa = min(a, 4)
    mov     r8d, eax
    cmp     r8d, 4
    jle     .sa_ok
    mov     r8d, 4
.sa_ok:
    ; sc = min(c, 8)
    mov     r9d, ecx
    cmp     r9d, 8
    jle     .sc_ok
    mov     r9d, 8
.sc_ok:
    ; left = 12 - sa - sc
    mov     r10d, 12
    sub     r10d, r8d
    sub     r10d, r9d

    cmp     ecx, 8
    jge     .adult_short
    ; 儿童不足 8 人：余下的糖果给成人
    mov     r11d, eax
    sub     r11d, r8d               ; 成人还缺多少
    cmp     r11d, r10d
    jle     .give_a
    mov     r11d, r10d
.give_a:
    add     r8d, r11d
    jmp     .served
.adult_short:
    cmp     eax, 4
    jge     .served
    ; 成人不足 4 人：余下的糖果给儿童
    mov     r11d, ecx
    sub     r11d, r9d
    cmp     r11d, r10d
    jle     .give_c
    mov     r11d, r10d
.give_c:
    add     r9d, r11d
.served:
    sub     eax, r8d
    sub     ecx, r9d
    test    ecx, ecx
    jle     .done
    add     edx, 5
    jmp     .round
.done:
    mov     eax, edx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
