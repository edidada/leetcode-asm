; LeetCode 419. Battleships in a Board
; int countBattleships(char **board, int boardSize, int *boardColSize)
;
; 战舰只按行或列连续排列且互不相邻，所以「自身是 X 且上方、左方都不是 X」的格子数就是战舰数。

default rel

section .text

global countBattleships
countBattleships:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, [rdx]

    xor     r15d, r15d
    xor     ebx, ebx
.row:
    cmp     ebx, r13d
    jge     .done
    xor     ebp, ebp
.col:
    cmp     ebp, r14d
    jge     .col_done
    mov     rax, [r12 + rbx*8]
    cmp     byte [rax + rbp], 'X'
    jne     .next
    test    ebx, ebx
    jz      .check_left
    mov     rdx, [r12 + rbx*8 - 8]
    cmp     byte [rdx + rbp], 'X'
    je      .next
.check_left:
    test    ebp, ebp
    jz      .count
    mov     rdx, [r12 + rbx*8]
    cmp     byte [rdx + rbp - 1], 'X'
    je      .next
.count:
    inc     r15d
.next:
    inc     ebp
    jmp     .col
.col_done:
    inc     ebx
    jmp     .row
.done:
    mov     eax, r15d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret