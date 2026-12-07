; LeetCode 3100. Water Bottles II
; int maxBottlesDrunk(int numBottles, int numExchange)
; 直接模拟：喝掉当前所有满瓶，用空瓶兑换新瓶，兑换所需的空瓶数递增。
;
; System V AMD64 ABI: edi = numBottles, esi = numExchange, 返回值 eax

default rel

section .text
global maxBottlesDrunk
maxBottlesDrunk:
    mov     eax, edi                ; 已喝瓶数
    mov     ecx, edi                ; 空瓶数
    mov     edx, esi                ; 当前兑换所需空瓶数
.loop:
    cmp     ecx, edx
    jl      .done
    sub     ecx, edx                ; 用掉空瓶
    inc     eax                     ; 喝掉兑换到的一瓶
    inc     ecx                     ; 产生一个新空瓶
    inc     edx                     ; 下次兑换要求加 1
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
