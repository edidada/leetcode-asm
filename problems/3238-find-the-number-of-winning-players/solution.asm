; LeetCode 3238. Find the Number of Winning Players
; int winningPlayerCount(int n, int **pick, int pickSize, int *pickColSize)
; 统计每个 (玩家, 颜色) 的球数，玩家 i 只要存在某颜色数量 > i 就获胜。
;
; System V AMD64 ABI: edi = n, rsi = pick, edx = pickSize

default rel

section .bss
align 4
win_cnt:
    resd 256

section .text
global winningPlayerCount
winningPlayerCount:
    push    r12
    mov     r12d, edi               ; n
    mov     r9, rsi                 ; pick
    mov     r10d, edx               ; pickSize

    lea     r11, [rel win_cnt]
    xor     ecx, ecx
.clear:
    cmp     ecx, 256
    jge     .cleared
    mov     dword [r11 + rcx*4], 0
    inc     ecx
    jmp     .clear
.cleared:

    xor     ecx, ecx
.fill:
    cmp     ecx, r10d
    jge     .filled
    mov     rax, [r9 + rcx*8]
    mov     edx, dword [rax]        ; player
    mov     eax, dword [rax + 4]    ; color
    shl     edx, 4
    add     edx, eax
    inc     dword [r11 + rdx*4]
    inc     ecx
    jmp     .fill
.filled:

    xor     r8d, r8d                ; winner count
    xor     ecx, ecx                ; player
.players:
    cmp     ecx, r12d
    jge     .done
    mov     edx, ecx
    shl     edx, 4
    xor     eax, eax                ; color
.colors:
    cmp     eax, 10
    jg      .next_player
    mov     esi, edx
    add     esi, eax
    mov     esi, dword [r11 + rsi*4]
    cmp     esi, ecx
    jg      .win
    inc     eax
    jmp     .colors
.win:
    inc     r8d
.next_player:
    inc     ecx
    jmp     .players
.done:
    mov     eax, r8d
    pop     r12
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
