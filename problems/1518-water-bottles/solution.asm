; LeetCode 1518. Water Bottles
; int numWaterBottles(int numBottles, int numExchange)
; 模拟兑换过程：每 numExchange 个空瓶换一瓶新水，累加喝到的瓶数。
;
; System V AMD64 ABI: edi = numBottles, esi = numExchange, 返回值 eax

default rel

section .text
global numWaterBottles
numWaterBottles:
    mov     r9d, edi                ; total drunk
    mov     r8d, edi                ; bottles currently held

.loop:
    cmp     r8d, esi
    jl      .done
    mov     eax, r8d
    xor     edx, edx
    div     esi                     ; eax = new bottles, edx = leftover empties
    add     r9d, eax                ; drink the new bottles
    add     edx, eax                ; leftover + new empties
    mov     r8d, edx
    jmp     .loop

.done:
    mov     eax, r9d
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
