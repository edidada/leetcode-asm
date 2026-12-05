; LeetCode 2660. Determine the Winner of a Bowling Game
; int isWinner(int *player1, int player1Size, int *player2, int player2Size)
; 若之前两球中任一球为 10，则当前球得分翻倍。
; 返回 1 表示玩家 1 获胜，2 表示玩家 2 获胜，0 表示平局。
;
; System V AMD64 ABI: rdi = player1, esi = player1Size,
;                     rdx = player2, ecx = player2Size

default rel

section .text
global isWinner
isWinner:
    push    r12
    push    r13
    push    r14

    mov     r12, rdx                ; player2
    mov     r13d, ecx               ; player2Size

    call    bowling_score           ; rdi/esi 已是玩家 1
    mov     r14d, eax               ; score1

    mov     rdi, r12
    mov     esi, r13d
    call    bowling_score           ; score2 -> eax

    cmp     r14d, eax
    jg      .player1
    jl      .player2
    xor     eax, eax
    jmp     .out
.player1:
    mov     eax, 1
    jmp     .out
.player2:
    mov     eax, 2
.out:
    pop     r14
    pop     r13
    pop     r12
    ret

; 输入 rdi = 分数数组, esi = 长度，输出 eax = 总分
bowling_score:
    xor     eax, eax
    xor     ecx, ecx
.loop:
    cmp     ecx, esi
    jge     .done
    mov     edx, dword [rdi + rcx*4]

    cmp     ecx, 1
    jl      .add
    cmp     dword [rdi + rcx*4 - 4], 10
    je      .double
    cmp     ecx, 2
    jl      .add
    cmp     dword [rdi + rcx*4 - 8], 10
    jne     .add
.double:
    add     edx, edx
.add:
    add     eax, edx
    inc     ecx
    jmp     .loop
.done:
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
