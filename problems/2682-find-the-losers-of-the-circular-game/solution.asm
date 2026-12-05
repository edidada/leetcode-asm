; LeetCode 2682. Find the Losers of the Circular Game
; int *circularGameLosers(int n, int k, int *returnSize)
; 模拟传球：记录每个朋友是否拿到过球，直到球回到已访问的人。
; 最后收集从未拿到过球的朋友编号（1..n）。
;
; System V AMD64 ABI: edi = n, esi = k, rdx = returnSize

default rel

section .bss
circular_seen:
    resb 64
align 4
circular_losers:
    resd 64

section .text
global circularGameLosers
circularGameLosers:
    lea     r8, [rel circular_seen]
    lea     r9, [rel circular_losers]
    mov     r10d, edi               ; n
    mov     r11d, esi               ; k
    mov     rsi, rdx                ; returnSize

    xor     ecx, ecx
.zero:
    cmp     ecx, r10d
    jge     .start
    mov     byte [r8 + rcx], 0
    inc     ecx
    jmp     .zero

.start:
    xor     edx, edx                ; pos = 0
    mov     byte [r8], 1            ; 起点 0（朋友 1）已访问
    mov     ecx, 1                  ; step = 1

.loop:
    mov     eax, ecx
    imul    eax, r11d               ; step * k
    add     eax, edx                ; + pos
    xor     edx, edx
    div     r10d                    ; edx = (pos + step*k) % n
    cmp     byte [r8 + rdx], 0
    jne     .collect                ; 球回到已访问的人，游戏结束
    mov     byte [r8 + rdx], 1
    inc     ecx
    jmp     .loop

.collect:
    xor     eax, eax                ; 失败者数量
    mov     ecx, 1
.collect_loop:
    cmp     ecx, r10d
    jg      .done
    cmp     byte [r8 + rcx], 0
    jne     .skip
    mov     dword [r9 + rax*4], ecx
    inc     eax
.skip:
    inc     ecx
    jmp     .collect_loop

.done:
    mov     dword [rsi], eax
    mov     rax, r9
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
