; LeetCode 2739. Total Distance Traveled
; int distanceTraveled(int mainTank, int additionalTank)
; 每消耗 5 升主油箱的油，可以额外加入 1 升（最多 additionalTank 次）。
; 模拟：剩余油量 >= 5 且还有额外油时，净消耗 4 升、总油量 +1。
;
; System V AMD64 ABI: edi = mainTank, esi = additionalTank, 返回值 eax

default rel

section .text
global distanceTraveled
distanceTraveled:
    mov     eax, edi                ; 总油量（升）
    mov     ecx, edi                ; 当前剩余油量

.loop:
    cmp     ecx, 5
    jl      .done
    test    esi, esi
    jle     .done
    sub     ecx, 4                  ; 消耗 5 升，补入 1 升
    dec     esi
    inc     eax
    jmp     .loop

.done:
    imul    eax, eax, 10            ; 每升行驶 10 公里
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
