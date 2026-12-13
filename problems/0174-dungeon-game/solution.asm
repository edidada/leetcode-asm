; LeetCode 174. Dungeon Game
; int calculateMinimumHP(int **dungeon, int dungeonSize, int *dungeonColSize)
;
; 从右下角往左上做 DP：hp[j] = max(1, min(hp[j+1], hp[j]) - d[i][j])，
; 单行滚动，越界处预置极大值。

default rel

section .bss
align 4
dp174: resd 205

section .text

global calculateMinimumHP
calculateMinimumHP:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    mov     r13d, esi
    mov     r14d, [rdx]
    lea     r15, [rel dp174]

    xor     ecx, ecx
.init:
    cmp     ecx, r14d
    jg      .init_done
    mov     dword [r15 + rcx*4], 0x3f3f3f3f
    inc     ecx
    jmp     .init
.init_done:
    mov     ebx, r13d
    dec     ebx
.row:
    cmp     ebx, 0
    jl      .done
    mov     ebp, r14d
    dec     ebp
.col:
    cmp     ebp, 0
    jl      .row_done
    mov     ecx, r13d
    dec     ecx
    cmp     ebx, ecx
    jne     .not_corner
    mov     ecx, r14d
    dec     ecx
    cmp     ebp, ecx
    jne     .not_corner
    mov     eax, 1
    jmp     .min_ok
.not_corner:
    mov     eax, [r15 + rbp*4 + 4]
    mov     edx, [r15 + rbp*4]
    cmp     eax, edx
    jle     .min_ok
    mov     eax, edx
.min_ok:
    mov     rcx, [r12 + rbx*8]
    sub     eax, [rcx + rbp*4]
    cmp     eax, 1
    jge     .store
    mov     eax, 1
.store:
    mov     [r15 + rbp*4], eax
    dec     ebp
    jmp     .col
.row_done:
    dec     ebx
    jmp     .row
.done:
    mov     eax, [r15]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret